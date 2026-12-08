// @ts-ignore
import { createClient } from "https://esm.sh/@supabase/supabase-js@2";
// @ts-ignore
import { Image } from "https://deno.land/x/imagescript@1.2.15/mod.ts";
// @ts-ignore
import { S3Client, PutObjectCommand } from "https://esm.sh/@aws-sdk/client-s3@3.568.0";
import { requireAuth } from "../_shared/auth.ts";

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
};

// Cache font to avoid re-fetching on every request
let cachedFont: Uint8Array | null = null;
async function getFont() {
  if (cachedFont) return cachedFont;
  try {
    const fontRes = await fetch("https://github.com/google/fonts/raw/main/ofl/outfit/Outfit-Bold.ttf");
    if (!fontRes.ok) throw new Error(`Font fetch failed: ${fontRes.status}`);
    cachedFont = new Uint8Array(await fontRes.arrayBuffer());
    return cachedFont;
  } catch (e) {
    console.error("Failed to fetch font, using default:", e);
    return null;
  }
}

Deno.serve(async (req: Request) => {
  if (req.method === "OPTIONS") {
    return new Response("ok", { headers: corsHeaders });
  }

  const denied = await requireAuth(req, ["admin", "vendor", "service"], corsHeaders);
  if (denied) return denied;

  try {
    const body = await req.json().catch(() => null);
    if (!body) throw new Error("Invalid JSON body");

    const { prompt, folder = "ai-thumbnails", author_id, no_watermark = true, aspect_ratio = "16:9" } = body;
    if (!prompt) throw new Error("Prompt is required");

    const truncatedPrompt = typeof prompt === 'string' ? prompt.substring(0, 1000) : "Wellness lifestyle";
    const GEMINI_API_KEY = Deno.env.get("GEMINI_API_KEY");
    const OPENAI_API_KEY = Deno.env.get("OPENAI_API_KEY");
    
    // 1. Generate clean, photorealistic visual prompt using Gemini 2.5 Flash if available
    let visualPrompt = "";
    if (GEMINI_API_KEY) {
      try {
        console.log("Refining visual prompt with Gemini 2.5 Flash...");
        const promptRes = await fetch(
          `https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key=${GEMINI_API_KEY}`,
          {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify({
              contents: [{
                role: "user",
                parts: [{
                  text: `You are an expert visual art director for a high-end health and wellness editorial magazine.
Article/Topic context: "${truncatedPrompt}"

Write a single, highly realistic, crystal-clear visual description of a photographic scene suitable for an article cover hero photo.
STRICT RULES:
1. Focus on ONE clear visual subject (e.g., fresh vibrant organic ingredients, clean modern wellness setting, serene morning routine, herbal tea with fresh herbs, high-end skincare bottles).
2. Specify 8k photographic details: crisp sharp focus, natural warm daylight, soft background bokeh, 50mm DSLR camera shot, vivid realistic textures.
3. DO NOT use words like "text", "paper", "writing", "card", "label", "banner", "logo", "watermark", or negative phrasing.
4. Output ONLY the 1-sentence photographic description. No quotes, no preamble.`
                }]
              }],
              generationConfig: { temperature: 0.7, maxOutputTokens: 150 }
            })
          }
        );
        if (promptRes.ok) {
          const promptData = await promptRes.json();
          visualPrompt = promptData.candidates?.[0]?.content?.parts?.[0]?.text?.trim() || "";
        }
      } catch (e) {
        console.error("Gemini visual prompt refinement error:", e);
      }
    }

    if (!visualPrompt) {
      // Fallback clean photographic visual prompt without negative words like "NO TEXT"
      const lower = truncatedPrompt.toLowerCase();
      const cleanConcept = truncatedPrompt.replace(/<[^>]*>/g, ' ').replace(/\s+/g, ' ').trim().substring(0, 150);
      let subject = "a vibrant, modern health and wellness lifestyle scene";
      
      if (lower.includes("garden") || lower.includes("plant") || lower.includes("leaf") || lower.includes("spray") || lower.includes("pest") || lower.includes("insect")) {
        subject = "lush green organic plant foliage with natural sunlight and fresh morning dew drops";
      } else if (lower.includes("recipe") || lower.includes("cook") || lower.includes("dish") || lower.includes("salad") || lower.includes("soup") || lower.includes("food")) {
        subject = "a freshly prepared colorful organic dish on a rustic wooden dining table";
      } else if (lower.includes("sleep") || lower.includes("rest") || lower.includes("night") || lower.includes("bedroom")) {
        subject = "a calm, peaceful bedroom setting with soft warm morning light streaming through curtains";
      } else if (lower.includes("skin") || lower.includes("beauty") || lower.includes("oil") || lower.includes("serum") || lower.includes("spa")) {
        subject = "natural organic skincare oil bottles on a white marble surface with fresh botanical accents";
      } else if (lower.includes("tea") || lower.includes("drink") || lower.includes("smoothie") || lower.includes("gut") || lower.includes("digest")) {
        subject = "a glass cup of warm herbal tea surrounded by fresh mint leaves and sunlight";
      }

      visualPrompt = `High-end editorial photograph of ${subject}, topic concept: ${cleanConcept}. Professional 50mm DSLR camera, sharp focus, natural daylight, soft bokeh, 8k photographic detail.`;
    }

    console.log("Final Visual Prompt:", visualPrompt);
    let errorDetails = "";

    const saveImage = async (blob: Blob, folder: string): Promise<string> => {
      const R2_ACCESS_KEY_ID = Deno.env.get("R2_ACCESS_KEY_ID");
      if (R2_ACCESS_KEY_ID) {
        try {
          console.log("Uploading to Cloudflare R2...");
          return await uploadToR2(blob, folder);
        } catch (r2Err: any) {
          console.error("R2 Upload failed, falling back to Supabase:", r2Err.message);
          return await uploadToSupabase(blob, folder, "image/jpeg");
        }
      } else {
        console.log("R2 not configured, uploading to Supabase...");
        return await uploadToSupabase(blob, folder, "image/jpeg");
      }
    };

    // 1. Try Pollinations AI (High-Definition FLUX model) - Primary to avoid AI tags
    try {
      console.log(`Attempting image generation with Pollinations FLUX (Primary)...`);
      const seed = Math.floor(Math.random() * 1000000);
      const width = aspect_ratio === "1:1" ? 1024 : 1280;
      const height = aspect_ratio === "1:1" ? 1024 : 720;
      const pollinationsUrl = `https://image.pollinations.ai/prompt/${encodeURIComponent(visualPrompt)}?width=${width}&height=${height}&model=flux&nologo=true&private=true&enhance=true&seed=${seed}`;

      const response = await fetch(pollinationsUrl);

      if (response.ok) {
        const blob = await response.blob();
        const finalBlob = no_watermark ? await stripMetadata(blob) : await watermarkImage(blob, author_id);
        const publicUrl = await saveImage(finalBlob, folder);
        console.log("Successfully generated HD image with Pollinations FLUX!");
        return new Response(JSON.stringify({ url: publicUrl }), {
          headers: { ...corsHeaders, "Content-Type": "application/json" },
          status: 200,
        });
      } else {
        errorDetails += `Pollinations AI Error (${response.status}) | `;
      }
    } catch (e: any) {
      errorDetails += `Pollinations AI Exception: ${e.message} | `;
    }

    // 2. Try OpenAI gpt-image-1 (Fallback; DALL-E 3 has been retired)
    if (OPENAI_API_KEY) {
      try {
        console.log(`Attempting fallback image generation with OpenAI gpt-image-1...`);
        const response = await fetch("https://api.openai.com/v1/images/generations", {
          method: "POST",
          headers: {
            "Content-Type": "application/json",
            Authorization: `Bearer ${OPENAI_API_KEY}`,
          },
          body: JSON.stringify({
            model: "gpt-image-1",
            prompt: visualPrompt,
            n: 1,
            quality: "high",
            size: aspect_ratio === "1:1" ? "1024x1024" : "1536x1024",
          }),
        });

        if (response.ok) {
          const aiData = await response.json();
          const item = aiData.data?.[0];
          let blob: Blob | null = null;
          if (item?.b64_json) {
            const bytes = Uint8Array.from(atob(item.b64_json), (c) => c.charCodeAt(0));
            blob = new Blob([bytes], { type: "image/png" });
          } else if (item?.url) {
            blob = await (await fetch(item.url)).blob();
          }
          if (blob) {
            const finalBlob = no_watermark ? await stripMetadata(blob) : await watermarkImage(blob, author_id);
            const publicUrl = await saveImage(finalBlob, folder);
            return new Response(JSON.stringify({ url: publicUrl }), {
              headers: { ...corsHeaders, "Content-Type": "application/json" },
              status: 200,
            });
          }
          errorDetails += "OpenAI returned no image data | ";
        } else {
          const errText = await response.text();
          errorDetails += `OpenAI Error (${response.status}): ${errText.substring(0, 100)}... | `;
        }
      } catch (e: any) {
        errorDetails += `OpenAI Exception: ${e.message} | `;
      }
    } else {
      errorDetails += "OPENAI_API_KEY not set | ";
    }

    // 3. Try Gemini image models (Imagen 3 has been removed from the API)
    if (GEMINI_API_KEY) {
      const finish = async (rawBlob: Blob) => {
        const finalBlob = no_watermark ? await stripMetadata(rawBlob) : await watermarkImage(rawBlob, author_id);
        const publicUrl = await saveImage(finalBlob, folder);
        return new Response(JSON.stringify({ url: publicUrl }), {
          headers: { ...corsHeaders, "Content-Type": "application/json" },
          status: 200,
        });
      };
      const b64ToBlob = (b64: string, mime: string) =>
        new Blob([Uint8Array.from(atob(b64), (c) => c.charCodeAt(0))], { type: mime });

      // 3a. Imagen 4 (predict API)
      for (const modelName of ["imagen-4.0-generate-001", "imagen-4.0-fast-generate-001"]) {
        try {
          console.log(`Attempting fallback image generation with ${modelName}...`);
          const response = await fetch(
            `https://generativelanguage.googleapis.com/v1beta/models/${modelName}:predict`,
            {
              method: "POST",
              headers: { "Content-Type": "application/json", "x-goog-api-key": GEMINI_API_KEY },
              body: JSON.stringify({
                instances: [{ prompt: visualPrompt }],
                parameters: { sampleCount: 1, aspectRatio: aspect_ratio === "1:1" ? "1:1" : "16:9" },
              }),
            },
          );
          if (response.ok) {
            const prediction = (await response.json()).predictions?.[0];
            if (prediction?.bytesBase64Encoded) {
              return await finish(b64ToBlob(prediction.bytesBase64Encoded, prediction.mimeType || "image/png"));
            }
            errorDetails += `${modelName} returned no image | `;
          } else {
            errorDetails += `${modelName} Error (${response.status}): ${(await response.text()).substring(0, 100)}... | `;
          }
        } catch (e: any) {
          errorDetails += `${modelName} Exception: ${e.message} | `;
        }
      }

      // 3b. Gemini 2.5 Flash Image (generateContent API)
      try {
        console.log("Attempting fallback image generation with gemini-2.5-flash-image...");
        const response = await fetch(
          "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash-image:generateContent",
          {
            method: "POST",
            headers: { "Content-Type": "application/json", "x-goog-api-key": GEMINI_API_KEY },
            body: JSON.stringify({
              contents: [{ parts: [{ text: visualPrompt }] }],
              generationConfig: {
                responseModalities: ["IMAGE"],
                imageConfig: { aspectRatio: aspect_ratio === "1:1" ? "1:1" : "16:9" },
              },
            }),
          },
        );
        if (response.ok) {
          const parts = (await response.json()).candidates?.[0]?.content?.parts || [];
          const img = parts.find((p: any) => p.inlineData?.data || p.inline_data?.data);
          const d = img?.inlineData || img?.inline_data;
          if (d?.data) {
            return await finish(b64ToBlob(d.data, d.mimeType || d.mime_type || "image/png"));
          }
          errorDetails += "gemini-2.5-flash-image returned no image | ";
        } else {
          errorDetails += `gemini-2.5-flash-image Error (${response.status}): ${(await response.text()).substring(0, 100)}... | `;
        }
      } catch (e: any) {
        errorDetails += `gemini-2.5-flash-image Exception: ${e.message} | `;
      }
    } else {
      errorDetails += "GEMINI_API_KEY not set | ";
    }

    throw new Error(`AI generation failed. Details: ${errorDetails}`);
  } catch (error: any) {
    console.error("AI Generation Error:", error.message);
    return new Response(JSON.stringify({ 
      error: error.message,
      suggestion: "Check your Gemini/OpenAI API keys in Supabase Edge Function secrets."
    }), {
      headers: { ...corsHeaders, "Content-Type": "application/json" },
      status: 400,
    });
  }
});

async function stripMetadata(imageBlob: Blob): Promise<Blob> {
  try {
    const mainImageData = new Uint8Array(await imageBlob.arrayBuffer());
    const mainImg = await Image.decode(mainImageData);
    // Encoding as JPEG via ImageScript drops all EXIF, XMP, and C2PA metadata
    const finalBuffer = await mainImg.encodeJPEG(95);
    return new Blob([finalBuffer], { type: 'image/jpeg' });
  } catch (e) {
    console.error("Metadata stripping failed:", e);
    return imageBlob;
  }
}

async function watermarkImage(imageBlob: Blob, authorId: string | null) {
  try {
    const supabaseAdmin = createClient(
      Deno.env.get("SUPABASE_URL") ?? "",
      Deno.env.get("SUPABASE_SERVICE_ROLE_KEY") ?? "",
    );

    let logoUrl = null;
    let vendorName = "Lifestyle Medicine Gateway";
    let representativeName = null;

    if (authorId && authorId.trim() !== "") {
      const { data: vendor } = await supabaseAdmin
        .from('vendor_profiles')
        .select('store_logo_url, store_name, representative_name')
        .eq('id', authorId)
        .single();
      
      if (vendor) {
        logoUrl = vendor.store_logo_url;
        vendorName = vendor.store_name;
        representativeName = vendor.representative_name;
      }
    }

    if (!logoUrl || logoUrl.toLowerCase().endsWith('.svg')) {
      logoUrl = "https://www.lifestylemedicinegateway.com/logo.png";
    }
    
    const logoRes = await fetch(logoUrl);
    if (!logoRes.ok) return imageBlob;
    
    const logoData = new Uint8Array(await logoRes.arrayBuffer());
    const mainImageData = new Uint8Array(await imageBlob.arrayBuffer());
    
    const mainImg = await Image.decode(mainImageData);
    const logoImg = await Image.decode(logoData);
    
    const targetWidth = mainImg.width * 0.06;
    logoImg.resize(targetWidth, Image.RESIZE_AUTO);
    
    const attributionText = representativeName ? `By ${representativeName}` : vendorName;
    const fontData = await getFont();
    let textImg = null;
    if (fontData) {
      textImg = Image.renderText(fontData, Math.max(14, mainImg.width * 0.014), attributionText, 0x1e293bff);
    }
    
    const padding = 10;
    const spacing = 8;
    const bgWidth = logoImg.width + (textImg ? textImg.width + spacing : 0) + (padding * 2);
    const bgHeight = Math.max(logoImg.height, textImg ? textImg.height : 0) + (padding * 2);
    
    const bg = new Image(bgWidth, bgHeight);
    bg.fill(0xffffffff); 
    
    bg.composite(logoImg, padding, (bgHeight - logoImg.height) / 2);
    if (textImg) {
      bg.composite(textImg, padding + logoImg.width + spacing, (bgHeight - textImg.height) / 2);
    }
    
    mainImg.composite(bg, mainImg.width - bg.width - 50, mainImg.height - bg.height - 50);
    // Encode with 95% JPEG quality to ensure sharp high resolution images
    const finalBuffer = await mainImg.encodeJPEG(95);
    return new Blob([finalBuffer], { type: 'image/jpeg' });
  } catch (e) {
    console.error("Watermarking failed:", e);
    return imageBlob;
  }
}

async function uploadToSupabase(blob: Blob, folder: string, contentType: string): Promise<string> {
  const supabaseAdmin = createClient(
    Deno.env.get("SUPABASE_URL") ?? "",
    Deno.env.get("SUPABASE_SERVICE_ROLE_KEY") ?? "",
  );

  const fileName = `${Date.now()}.jpeg`;
  const filePath = `${folder}/${fileName}`;

  const { error: uploadError } = await supabaseAdmin.storage
    .from("media")
    .upload(filePath, blob, {
      contentType,
      cacheControl: "3600",
      upsert: true,
    });

  if (uploadError) throw uploadError;

  const { data: publicUrlData } = supabaseAdmin.storage.from("media").getPublicUrl(filePath);
  return publicUrlData.publicUrl;
}

async function uploadToR2(blob: Blob, folder: string): Promise<string> {
  const R2_ACCESS_KEY_ID = Deno.env.get("R2_ACCESS_KEY_ID");
  const R2_SECRET_ACCESS_KEY = Deno.env.get("R2_SECRET_ACCESS_KEY");
  const R2_ENDPOINT = Deno.env.get("R2_ENDPOINT");
  const R2_BUCKET_NAME = Deno.env.get("R2_BUCKET_NAME");
  const R2_CUSTOM_DOMAIN = Deno.env.get("R2_CUSTOM_DOMAIN");

  if (!R2_ACCESS_KEY_ID || !R2_SECRET_ACCESS_KEY || !R2_ENDPOINT || !R2_BUCKET_NAME) {
    throw new Error("Missing R2 configuration secrets");
  }

  const fileName = `${folder}/${Date.now()}.jpeg`;
  const arrayBuffer = await blob.arrayBuffer();

  const s3Client = new S3Client({
    region: "auto",
    endpoint: R2_ENDPOINT,
    credentials: {
      accessKeyId: R2_ACCESS_KEY_ID,
      secretAccessKey: R2_SECRET_ACCESS_KEY,
    },
  });

  const command = new PutObjectCommand({
    Bucket: R2_BUCKET_NAME,
    Key: fileName,
    Body: new Uint8Array(arrayBuffer),
    ContentType: "image/jpeg",
  });

  await s3Client.send(command);

  const publicUrl = R2_CUSTOM_DOMAIN
    ? `https://${R2_CUSTOM_DOMAIN}/${fileName}`
    : `${R2_ENDPOINT}/${R2_BUCKET_NAME}/${fileName}`;

  return publicUrl;
}
