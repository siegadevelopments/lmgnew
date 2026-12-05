-- December 2026 social campaign: summer sun care, gifts under $50, rest and the new year.
-- Adds 24 DRAFT posts (12 ideas x Facebook + Instagram) to the admin Marketing tab.
-- Nothing is published until an admin approves each draft, which pushes it to Buffer.
--
-- Images are on Cloudflare R2 (media.lifestylemedicinegateway.com). Buffer fetches them at approval time.
-- Run once in the Supabase SQL Editor. Re-running is safe: titles that already exist are skipped.
-- Times are Melbourne (AEDT, +11): Instagram 7:00pm, Facebook 7:30pm, as in November.
-- Prices and product names were read from the live catalogue on 5 Dec 2026. Read the checks in
-- 2026-12-summer-and-gifting.md before approving anything.

insert into public.scheduled_posts
  (title, caption, hashtags, image_url, source_type, source_url, platforms, scheduled_at, status)
select v.title, v.caption, '{}'::text[], v.image_url, v.source_type, v.source_url, array[v.platform], v.scheduled_at, 'draft'
from (values

-- 1. Mon 7 Dec: sun safety education ------------------------------------------------------------
('Dec 1: Sun-smart summer guide (IG)', 'instagram', timestamptz '2026-12-07 19:00+11', 'article',
 'https://media.lifestylemedicinegateway.com/articles/c9d336ba-d26a-4622-9f7a-d27e91657da9/1794533457060_Chelsea_with_Illumino_for_Website__1800___840_px___1800___10',
 'https://www.lifestylemedicinegateway.com/articles/how-to-prevent-sun-damage-signs-on-mature-skin-during-summer-716',
$c$If you grew up in Australia in the 70s, 80s or 90s, you probably have a complicated relationship with the sun.

Baby oil, tanning reflectors and the idea that a "base tan" was protection. We know more now, and what we do from here still counts.

Our guide explains how UV can affect skin over time, and why looking after your skin barrier is about skin health, not only appearance.

This is general information, not medical advice. If you're worried about a mark or spot on your skin, see your GP.

Read the guide at the link in our bio, or visit:
https://www.lifestylemedicinegateway.com/articles/how-to-prevent-sun-damage-signs-on-mature-skin-during-summer-716

#SunSmart #AustralianSummer #SkinHealth #LifestyleMedicineGateway$c$),

('Dec 1: Sun-smart summer guide (FB)', 'facebook', timestamptz '2026-12-07 19:30+11', 'article',
 'https://media.lifestylemedicinegateway.com/articles/c9d336ba-d26a-4622-9f7a-d27e91657da9/1794533457060_Chelsea_with_Illumino_for_Website__1800___840_px___1800___10',
 'https://www.lifestylemedicinegateway.com/articles/how-to-prevent-sun-damage-signs-on-mature-skin-during-summer-716',
$c$Be honest: did you grow up with baby oil and a "base tan"?

Plenty of us did, and plenty of us now think harder about sun protection. The good news is that what we do from here still counts.

Our guide looks at how UV can affect skin over time, and why protecting your skin barrier is about skin health, not only appearance. It's general information, not medical advice, so see your GP if you're concerned about a spot or change in your skin.

What's the one sun habit you've changed over the years? Tell us in the comments.

https://www.lifestylemedicinegateway.com/articles/how-to-prevent-sun-damage-signs-on-mature-skin-during-summer-716$c$),

-- 2. Wed 9 Dec: A Better Sun & Sea Cream ---------------------------------------------------------
('Dec 2: A Better Sun and Sea Cream (IG)', 'instagram', timestamptz '2026-12-09 19:00+11', 'product',
 'https://media.lifestylemedicinegateway.com/products/mirrored/6e3901c236969962.jpg',
 'https://www.lifestylemedicinegateway.com/products/sun-and-sea',
$c$Made for life outdoors.

Sun & Sea from A Better is an organic tallow cream with non-nano zinc oxide, $32.95.

Sun protection works best as a combination: shade, clothing, a hat and sunscreen. Check the label and product page for directions and sun protection details.

Tap the link in our bio, or visit:
https://www.lifestylemedicinegateway.com/products/sun-and-sea

#SunSmart #AustralianSummer #NaturalSkincare #LifestyleMedicineGateway$c$),

('Dec 2: A Better Sun and Sea Cream (FB)', 'facebook', timestamptz '2026-12-09 19:30+11', 'product',
 'https://media.lifestylemedicinegateway.com/products/mirrored/6e3901c236969962.jpg',
 'https://www.lifestylemedicinegateway.com/products/sun-and-sea',
$c$A zinc-based option for summer outdoors.

Sun & Sea from independent vendor A Better is an organic tallow cream made with non-nano zinc oxide, $32.95.

Sunscreen is only one part of staying sun smart. Shade, clothing and a hat matter too. Check the label and product page for directions and sun protection details before you buy.

https://www.lifestylemedicinegateway.com/products/sun-and-sea$c$),

-- 3. Fri 11 Dec: community question ------------------------------------------------------------
('Dec 3: Summer bag question (IG)', 'instagram', timestamptz '2026-12-11 19:00+11', 'custom',
 'https://media.lifestylemedicinegateway.com/products/restored/11859-1-1791703297175.jpg',
 'https://www.lifestylemedicinegateway.com/products/natural-sun-balm-60g',
$c$What's always in your summer bag?

Hat, water bottle, a book? Tell us in the comments. We'll share some of our favourites next week.

Pictured: Catchin' Rays Natural Sun Balm, a beef tallow and zinc sun balm in a 60g tin, $27. Check the label for directions and sun protection details.

https://www.lifestylemedicinegateway.com/products/natural-sun-balm-60g

#AustralianSummer #SunSmart #LifestyleMedicineGateway$c$),

('Dec 3: Summer bag question (FB)', 'facebook', timestamptz '2026-12-11 19:30+11', 'custom',
 'https://media.lifestylemedicinegateway.com/products/restored/11859-1-1791703297175.jpg',
 'https://www.lifestylemedicinegateway.com/products/natural-sun-balm-60g',
$c$What's always in your summer bag?

A hat, a water bottle, a good book? We'd love to hear what you never leave home without.

Pictured: Catchin' Rays Natural Sun Balm, a beef tallow and zinc sun balm in a 60g tin, $27. Check the label for directions and sun protection details.

https://www.lifestylemedicinegateway.com/products/natural-sun-balm-60g$c$),

-- 4. Mon 14 Dec: gifts under $50 -----------------------------------------------------------------
('Dec 4: Gifts under $50 (IG)', 'instagram', timestamptz '2026-12-14 19:00+11', 'custom',
 'https://media.lifestylemedicinegateway.com/products/mirrored/914d1446db9c892f.png',
 'https://www.lifestylemedicinegateway.com/products',
$c$Four small-batch gifts, all under $50, from four independent vendors:

🌿 Lavvish Handcrafted Lip Balm, $10
🌿 A Better Organic Castor Oil Soap Bar, $15
🌿 Catchin' Rays Natural Sun Balm, 60g, $27
🌿 Indagare Rose & Neroli Organic Body Scrub, $49

Small gifts, from makers we're proud to have on LMG.

Browse them at the link in our bio, or visit:
https://www.lifestylemedicinegateway.com/products

#GiftsUnder50 #SupportSmallBusiness #ChristmasGiftIdeas #LifestyleMedicineGateway$c$),

('Dec 4: Gifts under $50 (FB)', 'facebook', timestamptz '2026-12-14 19:30+11', 'custom',
 'https://media.lifestylemedicinegateway.com/products/mirrored/914d1446db9c892f.png',
 'https://www.lifestylemedicinegateway.com/products',
$c$Still working through the gift list? Here are four ideas, all under $50, from four independent vendors on LMG:

🌿 Lavvish Handcrafted Lip Balm, $10
🌿 A Better Organic Castor Oil Soap Bar, $15
🌿 Catchin' Rays Natural Sun Balm, 60g, $27
🌿 Indagare Rose & Neroli Organic Body Scrub, $49

Every one comes from a small business. Which would you give?

https://www.lifestylemedicinegateway.com/products$c$),

-- 5. Wed 16 Dec: Lavvish spotlight ---------------------------------------------------------------
('Dec 5: Meet Lavvish (IG)', 'instagram', timestamptz '2026-12-16 19:00+11', 'custom',
 'https://media.lifestylemedicinegateway.com/products/lavvish/hydrating-colour-changing-lip-gloss-vitamin-e-cocoa-butter-shea-butter-for-customized-lip-care.png',
 'https://www.lifestylemedicinegateway.com/vendors/lavvish',
$c$New on LMG: meet Lavvish.

Lip care in small, giftable sizes:

💋 Handcrafted lip balms with vitamin E, $8 to $10, in flavours including Bubble Gum, Sherbet, Black Cherry and Musk
💋 Hydrating Colour Changing Lip Gloss with vitamin E, cocoa butter and shea butter, $12

A stocking filler that won't cost much.

See the whole range at the link in our bio, or visit:
https://www.lifestylemedicinegateway.com/vendors/lavvish

#NewOnLMG #LipCare #StockingFillers #SupportSmallBusiness #LifestyleMedicineGateway$c$),

('Dec 5: Meet Lavvish (FB)', 'facebook', timestamptz '2026-12-16 19:30+11', 'custom',
 'https://media.lifestylemedicinegateway.com/products/lavvish/hydrating-colour-changing-lip-gloss-vitamin-e-cocoa-butter-shea-butter-for-customized-lip-care.png',
 'https://www.lifestylemedicinegateway.com/vendors/lavvish',
$c$A warm welcome to Lavvish, one of the newest vendors on Lifestyle Medicine Gateway.

Their range includes handcrafted lip balms with vitamin E ($8 to $10, in flavours like Bubble Gum, Sherbet, Black Cherry and Musk) and a Hydrating Colour Changing Lip Gloss with vitamin E, cocoa butter and shea butter ($12).

Small, giftable and easy on the budget. Which flavour would you pick?

https://www.lifestylemedicinegateway.com/vendors/lavvish$c$),

-- 6. Fri 18 Dec: slow down before Christmas ------------------------------------------------------
('Dec 6: Slow down before Christmas (IG)', 'instagram', timestamptz '2026-12-18 19:00+11', 'article',
 'https://media.lifestylemedicinegateway.com/%20(1).uploads/2024/12/healthy-busy-professional.jpg',
 'https://www.lifestylemedicinegateway.com/articles/why-lifestyle-medicine-is-the-key-to-managing-stress-for-busy-professionals',
$c$The week before Christmas can feel like a sprint.

Three small things that may help:

1. Take a few minutes to focus on your breath
2. Move your body, even a short walk
3. Protect your sleep

None of it is a quick fix, but small habits can make a busy week feel more manageable.

Our guide to managing stress for busy people has more. It's general information, not medical advice.

Read it at the link in our bio, or visit:
https://www.lifestylemedicinegateway.com/articles/why-lifestyle-medicine-is-the-key-to-managing-stress-for-busy-professionals

#StressManagement #SelfCare #LifestyleMedicine #LifestyleMedicineGateway$c$),

('Dec 6: Slow down before Christmas (FB)', 'facebook', timestamptz '2026-12-18 19:30+11', 'article',
 'https://media.lifestylemedicinegateway.com/%20(1).uploads/2024/12/healthy-busy-professional.jpg',
 'https://www.lifestylemedicinegateway.com/articles/why-lifestyle-medicine-is-the-key-to-managing-stress-for-busy-professionals',
$c$The week before Christmas can feel like a sprint.

Three small things that may help: a few minutes focusing on your breath, some movement (even a short walk), and protecting your sleep.

Our guide to managing stress for busy people looks at lifestyle approaches. It's general information, not medical advice.

What helps you slow down in a busy week? Share your tips below.

https://www.lifestylemedicinegateway.com/articles/why-lifestyle-medicine-is-the-key-to-managing-stress-for-busy-professionals$c$),

-- 7. Mon 21 Dec: summer recipe -------------------------------------------------------------------
('Dec 7: Pineapple and cucumber salad (IG)', 'instagram', timestamptz '2026-12-21 19:00+11', 'recipe',
 'https://media.lifestylemedicinegateway.com/ai-thumbnails/1780073597236.jpeg',
 'https://www.lifestylemedicinegateway.com/recipes/pineapple-and-cucumber-salad',
$c$Hot day, no oven needed.

Pineapple and Cucumber Salad: diced pineapple, thinly sliced cucumber and fresh mint, tossed in olive oil and lime juice with a little salt and pepper (honey is optional). Serve it chilled.

Easy to bring to a Christmas lunch, too.

Get the full recipe at the link in our bio, or visit:
https://www.lifestylemedicinegateway.com/recipes/pineapple-and-cucumber-salad

#SummerRecipes #HealthyEating #ChristmasLunch #LifestyleMedicineGateway$c$),

('Dec 7: Pineapple and cucumber salad (FB)', 'facebook', timestamptz '2026-12-21 19:30+11', 'recipe',
 'https://media.lifestylemedicinegateway.com/ai-thumbnails/1780073597236.jpeg',
 'https://www.lifestylemedicinegateway.com/recipes/pineapple-and-cucumber-salad',
$c$Too hot to cook? This one needs no oven.

Our Pineapple and Cucumber Salad combines diced pineapple, thinly sliced cucumber and fresh mint with olive oil, lime juice, salt and pepper (honey optional). Serve it chilled, and it travels well to a Christmas lunch.

What's your go-to dish for a hot Australian Christmas?

https://www.lifestylemedicinegateway.com/recipes/pineapple-and-cucumber-salad$c$),

-- 8. Wed 23 Dec: Discovery Kit ------------------------------------------------------------------
('Dec 8: Discovery Kit try before you commit (IG)', 'instagram', timestamptz '2026-12-23 19:00+11', 'product',
 'https://media.lifestylemedicinegateway.com/marketing/2026-11/best-sellers-discovery-kit.jpg',
 'https://www.lifestylemedicinegateway.com/products/best-sellers-discovery-kit',
$c$Not sure which skincare suits you? Try five before you commit.

The Founder's Formula Best Sellers Discovery Kit has five 5 mL minis for $89, valued at $99. Founder's Formula is a Sunshine Coast brand that uses Australian native botanicals.

A treat for yourself, or a thank-you for someone else.

Tap the link in our bio, or visit:
https://www.lifestylemedicinegateway.com/products/best-sellers-discovery-kit

#AustralianSkincare #NaturalSkincare #FoundersFormula #LifestyleMedicineGateway$c$),

('Dec 8: Discovery Kit try before you commit (FB)', 'facebook', timestamptz '2026-12-23 19:30+11', 'product',
 'https://media.lifestylemedicinegateway.com/marketing/2026-11/best-sellers-discovery-kit.jpg',
 'https://www.lifestylemedicinegateway.com/products/best-sellers-discovery-kit',
$c$Buying full-size skincare without knowing whether it suits you can be a gamble.

The Founder's Formula Best Sellers Discovery Kit lets you try five 5 mL minis for $89, valued at $99. Founder's Formula is a Sunshine Coast skincare brand built around Australian native botanicals.

A good way to treat yourself over the break.

https://www.lifestylemedicinegateway.com/products/best-sellers-discovery-kit$c$),

-- 9. Thu 24 Dec: Christmas Eve recipe and question --------------------------------------------------
('Dec 9: No-bake mango pie (IG)', 'instagram', timestamptz '2026-12-24 19:00+11', 'recipe',
 'https://media.lifestylemedicinegateway.com/ai-thumbnails/1780073416610.jpeg',
 'https://www.lifestylemedicinegateway.com/recipes/mango-passion-fruit-chia-pie-no-bake',
$c$A dessert for the Christmas table that needs no oven.

Our No-Bake Mango, Passion Fruit & Chia Pie has an almond, date and coconut crust with a mango, passion fruit and chia filling.

What's the one dish your family can't skip tomorrow?

Get the full recipe at the link in our bio, or visit:
https://www.lifestylemedicinegateway.com/recipes/mango-passion-fruit-chia-pie-no-bake

#ChristmasEve #SummerDessert #HealthyEating #LifestyleMedicineGateway$c$),

('Dec 9: No-bake mango pie (FB)', 'facebook', timestamptz '2026-12-24 19:30+11', 'recipe',
 'https://media.lifestylemedicinegateway.com/ai-thumbnails/1780073416610.jpeg',
 'https://www.lifestylemedicinegateway.com/recipes/mango-passion-fruit-chia-pie-no-bake',
$c$Merry Christmas Eve from all of us at Lifestyle Medicine Gateway.

If you still need a dessert for tomorrow, our No-Bake Mango, Passion Fruit & Chia Pie has an almond, date and coconut crust with a mango, passion fruit and chia filling. No oven needed.

What's the one dish your family can't skip at Christmas?

https://www.lifestylemedicinegateway.com/recipes/mango-passion-fruit-chia-pie-no-bake$c$),

-- 10. Mon 28 Dec: small habits, sleep ---------------------------------------------------------------
('Dec 10: One small habit for the new year (IG)', 'instagram', timestamptz '2026-12-28 19:00+11', 'article',
 'https://media.lifestylemedicinegateway.com/%20(1).uploads/2025/12/sound-sleep.jpg',
 'https://www.lifestylemedicinegateway.com/articles/sound-sleep-routine',
$c$Small changes can make healthy habits easier to keep.

If you're thinking about the new year, try starting with one sleep habit:

1. Aim for a consistent bedtime and wake time, even on weekends
2. Switch off screens before bed, as blue light from phones and TVs can interfere with melatonin

Our guide to a sound sleep routine has more. It's general information, not medical advice.

Read it at the link in our bio, or visit:
https://www.lifestylemedicinegateway.com/articles/sound-sleep-routine

#SleepHealth #HealthyHabits #NewYear #LifestyleMedicineGateway$c$),

('Dec 10: One small habit for the new year (FB)', 'facebook', timestamptz '2026-12-28 19:30+11', 'article',
 'https://media.lifestylemedicinegateway.com/%20(1).uploads/2025/12/sound-sleep.jpg',
 'https://www.lifestylemedicinegateway.com/articles/sound-sleep-routine',
$c$Small changes can make healthy habits easier to keep.

If you're thinking about the new year, one place to start is sleep. Aim for a consistent bedtime and wake time (even on weekends), and switch off screens before bed, as blue light can interfere with melatonin.

Our guide to a sound sleep routine has more. It's general information, not medical advice.

What's the one habit you'd like to build in the new year?

https://www.lifestylemedicinegateway.com/articles/sound-sleep-routine$c$),

-- 11. Tue 29 Dec: Healthy Ageing Starter Kit (email sign-up) ----------------------------------------
('Dec 11: Healthy Ageing Starter Kit (IG)', 'instagram', timestamptz '2026-12-29 19:00+11', 'custom',
 'https://media.lifestylemedicinegateway.com/admin_uploads/1785746329786_health-bank.png',
 'https://www.lifestylemedicinegateway.com/healthy-aging-starter-kit',
$c$A free guide to start the new year.

Our Healthy Ageing Starter Kit is a free, evidence-based guide to lifestyle medicine, written for health-conscious Australian adults.

It's general information, not medical advice.

Download it free at the link in our bio, or visit:
https://www.lifestylemedicinegateway.com/healthy-aging-starter-kit

#HealthyAgeing #LifestyleMedicine #NewYear #LifestyleMedicineGateway$c$),

('Dec 11: Healthy Ageing Starter Kit (FB)', 'facebook', timestamptz '2026-12-29 19:30+11', 'custom',
 'https://media.lifestylemedicinegateway.com/admin_uploads/1785746329786_health-bank.png',
 'https://www.lifestylemedicinegateway.com/healthy-aging-starter-kit',
$c$Looking for a calm, practical start to the new year?

Our Healthy Ageing Starter Kit is a free, evidence-based guide to lifestyle medicine. It's general information, not medical advice, and it's yours to download at no cost.

https://www.lifestylemedicinegateway.com/healthy-aging-starter-kit$c$),

-- 12. Wed 30 Dec: wind down ------------------------------------------------------------------------
('Dec 12: Relax and Nourish Body Oil (IG)', 'instagram', timestamptz '2026-12-30 19:00+11', 'product',
 'https://media.lifestylemedicinegateway.com/products/c9d336ba-d26a-4622-9f7a-d27e91657da9/1794532703696_Body_Oil_Shop.jpg',
 'https://www.lifestylemedicinegateway.com/products/relax-nourish-organic-body-oil-320',
$c$A slow end to the year.

Relax & Nourish Organic Body Oil from Indagare Natural Beauty, $74. A small ritual for the last evenings of December.

Tap the link in our bio, or visit:
https://www.lifestylemedicinegateway.com/products/relax-nourish-organic-body-oil-320

#SelfCare #NaturalSkincare #SupportSmallBusiness #LifestyleMedicineGateway$c$),

('Dec 12: Relax and Nourish Body Oil (FB)', 'facebook', timestamptz '2026-12-30 19:30+11', 'product',
 'https://media.lifestylemedicinegateway.com/products/c9d336ba-d26a-4622-9f7a-d27e91657da9/1794532703696_Body_Oil_Shop.jpg',
 'https://www.lifestylemedicinegateway.com/products/relax-nourish-organic-body-oil-320',
$c$A slow end to the year.

Relax & Nourish Organic Body Oil from independent vendor Indagare Natural Beauty, $74. A small ritual for the last evenings of December.

How will you wind down this week?

https://www.lifestylemedicinegateway.com/products/relax-nourish-organic-body-oil-320$c$)

) as v(title, platform, scheduled_at, source_type, image_url, source_url, caption)
where not exists (select 1 from public.scheduled_posts p where p.title = v.title);

-- Check: should return 24 rows, all 'draft'.
select title, platforms, scheduled_at at time zone 'Australia/Melbourne' as melbourne_time, status
from public.scheduled_posts
where scheduled_at >= '2026-12-01' and scheduled_at < '2027-01-01'
order by scheduled_at, title;
