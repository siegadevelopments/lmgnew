# December 2026: Indagare Body Oil ad

Paid test for the Indagare Natural Beauty Relax & Nourish Organic Body Oil, running after Christmas. It sits beside the Founder's Formula option in [2026-12-discovery-kit-new-year-ad.md](2026-12-discovery-kit-new-year-ad.md). Rules: [paid-social.md](../social/paid-social.md).

- **Status:** draft, written 20 Dec 2026. Nothing is created in Ads Manager yet.
- **Product:** Relax & Nourish Organic Body Oil, $74. https://www.lifestylemedicinegateway.com/products/relax-nourish-organic-body-oil-320
- **Why this product:** it has the highest price among the non-Founder's Formula products in the December plan, and an organic post for it is already scheduled for Wed 30 Dec ("A slow end to the year").

## Break-even: the main risk

At the default 10% commission LMG keeps $7.40 on a $74 sale. After Stripe fees that leaves about $5.80 on a card sale and about $2.70 on an Afterpay sale. A cold ad that wins a sale for under about $5 is unlikely, so this test is expected to lose money unless one of these is true:

1. **Indagare has a custom commission rate above 10%.** Check Admin > Vendors. Record the rate here: `____`. Break-even per sale = price x rate minus about $1.56 (card fee).
2. **Indagare agrees to split the ad cost.** Asked on 20 Dec 2026: **Indagare will not co-fund.** LMG pays the full ad cost.

If the commission rate is not above 10%, run it as a small learning test only (cap below) or use the Founder's Formula Discovery Kit instead.

## Decisions

| | |
|---|---|
| Angle | A slow end to the year. A small wind-down ritual. |
| Audience | Cold, Australia, 18+, Advantage+ audience. There is no useful retargeting pool for this product yet, since only organic posts have sent people to it. |
| Objective | Sales, optimised for Add to Cart. Expect "Learning limited". |
| Dates | Submit for review Wed 23 Dec, run Sat 26 Dec to Fri 8 Jan |
| Budget | $5 a day, about $65 for the run |
| Stop rule | About 3x break-even with no purchase. With the default 10% that is about $15, which is below Meta's learning needs, so use a flat cap of $40 with no purchase instead, unless commission or co-funding changes the figure. |
| Budget cap | Part of the $800 paid-test cap, about $189 already spent. Check Admin > Meta Ads for the exact figure. |

## Ad copy (Australian English)

The copy uses only what the product title and the existing organic post say. Most vendor products have no description in the database, so confirm ingredients and details with Indagare before adding any.

**Option A (recommended)**
- Primary text: `A slow end to the year. Relax & Nourish Organic Body Oil from Indagare Natural Beauty, $74. A small ritual for the last evenings of December and the first of the new year. Made by an independent Australian vendor on Lifestyle Medicine Gateway.`
- Headline: `Relax & Nourish Body Oil, $74`
- Description: `An independent Australian vendor`
- Call to action: Shop now

**Option B (treat yourself)**
- Primary text: `Christmas is done. This one is for you. Indagare's Relax & Nourish Organic Body Oil, $74. A small evening ritual from an independent vendor.`
- Headline: `A treat for you, $74`
- Description: `Organic body oil`
- Call to action: Shop now

**Alternate hooks (first line only)**
- `A small ritual for the last evenings of the year.`
- `Spent on everyone else? Here is one for you.`

**URL parameters:** `utm_source=facebook&utm_medium=paid&utm_campaign=ny2026-bodyoil`

## Claims to avoid and facts to confirm

- No promises about relaxation, sleep, skin results or "calming" effects. The copy describes a ritual, not an outcome.
- Check "organic" against the vendor's certification or the product label before running it as an ad. The product title says "Organic", and ads face stricter review than organic posts.
- No discount wording, no shipping or Afterpay line unless reconfirmed on the live checkout.
- Size confirmed on 20 Dec 2026: the bottle is 100 mL. Still confirm with Indagare that they can dispatch promptly after Christmas, and tell them the ad starts on 26 Dec.

## Image

Made on 20 Dec 2026: `public/marketing/2026-12/indagare-body-oil-price.jpg` (1080 x 1350). It is the vendor's shop packshot (`.../products/c9d336ba-d26a-4622-9f7a-d27e91657da9/1794532703696_Body_Oil_Shop.jpg`, white background, no watermark) scaled onto a white canvas, with a dark green band reading **Body Oil, $74** over **A slow end to the year**. The price is on the image because its absence was the likely cause of the November result. Placements: Facebook Feed and Instagram Feed only, so the band is not cropped.

The bottle label reads "18 pristine botanical oils, 100% natural, 100 ML". The ad copy does not repeat those claims. The product URL ends in `-320`, which does not match the 100 mL on the bottle, the size is confirmed as 100 mL (20 Dec 2026). Confirm the $74 price is for this bottle before launch. Put the image on R2 if you want a public URL (the November images were hosted at `https://media.lifestylemedicinegateway.com/marketing/2026-11/`).

## Ads Manager setup

Same build as the setup sheet in [2026-11-founders-formula.md](2026-11-founders-formula.md), with these differences:

1. New campaign `LMG | NY2026 | Sales-AddToCart-Oil`, objective Sales (or reuse the Kit campaign from the other file as a second ad set if both are run, so budgets stay together).
2. Ad set `Cold | AU | Advantage+ | Oil`: Website conversions, Add to cart event, $5 a day, 26 Dec to 8 Jan, Australia, 18+, Advantage+ audience.
3. Ad `Oil | slow end | image`: Option A copy, the image above, the link above with the UTM parameters.
4. Multi-advertiser ads and Advantage+ creative enhancements off.

## Before activating

1. Record Indagare's commission rate and any co-funding agreement in the section above.
2. Open the product page on a phone as a cold visitor and check the price, what the product is, and the Add to cart button.
3. Submit the ad on Wed 23 Dec and check for a rejection before 26 Dec.

## Results

Fill this in after the run: spend, reach, add to carts, purchases, cost per purchase and revenue. Log the finding in [experiments.md](../social/experiments.md).
