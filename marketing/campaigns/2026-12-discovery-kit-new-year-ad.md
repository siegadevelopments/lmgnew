# December 2026: Discovery Kit new-year ad

Paid test for the Founder's Formula Best Sellers Discovery Kit, running after Christmas. It follows the Black Friday test in [2026-11-founders-formula.md](2026-11-founders-formula.md) and the rules in [paid-social.md](../social/paid-social.md). The organic December posts are separate: [2026-12-summer-and-gifting.md](2026-12-summer-and-gifting.md).

- **Status:** draft, written 20 Dec 2026. Nothing is created in Ads Manager yet.
- **Why after Christmas:** postage cut-offs for Christmas delivery have passed. The ad makes no Christmas or delivery promise.
- **Why this product:** Founder's Formula pays 25% commission, so break-even is about $18 a sale (the same figure as the November plan). Under-$50 products from other vendors earn about $1 to $5 a sale at the default 10%, which no cold ad can beat.
- **Why this audience first:** AddToCart is now Active in Events Manager (6 events seen on 20 Dec, some probably test clicks) and the November cold ad got no add to carts. Start with people who have already viewed a product page.

## What the November Kit ad did (Ads Manager export, 20 Nov to 19 Dec 2026)

Ad set `Cold | AU | Advantage+ | Kit` ran 27 Nov to 2 Dec (completed): $49.83 spent, 3,647 impressions, 2,907 reach, 95 view content results at $0.52 each. The export shows no add to cart or purchase result. No Sales (Add to Cart) campaign appears in the export, so it was never run, and the 6 add-to-cart events in Events Manager are probably tests. Nothing is running now. Spend to date is about $180 ($130.23 plus $49.83) of the $800 cap. A cold Kit ad has now produced about 350 cheap visits and no add to carts, so this plan keeps retargeting first and treats any cold ad set as optional.

## Decisions

| | |
|---|---|
| Product | Best Sellers Discovery Kit, $89 (5 x 5 mL minis, valued at $99) |
| Link | https://www.lifestylemedicinegateway.com/products/best-sellers-discovery-kit |
| Angle | A skincare reset for the new year. Try five before you commit. |
| Structure | Retarget first. Add a cold ad set only if retargeting produces add to carts. |
| Objective | Sales, optimised for Add to Cart (not Purchase: there is no purchase history yet, and $5 a day is far below the roughly 50 events a week Meta wants). Expect "Learning limited". |
| Dates | Submit for review Wed 23 Dec, run Sat 26 Dec to Fri 8 Jan |
| Budget | Retargeting ad set $5 a day, about $75 for the run. Cold ad set (if added) $5 a day. |
| Stop rule | About $55 spent with no purchase, per ad set |
| Budget cap | $800 for the whole paid test, about $189 already spent (check Admin > Meta Ads for the exact figure). LMG pays alone, as the vendor declined co-funding. |

## Ad copy (Australian English)

Option A is recommended. Both lead with the price so it shows before "See more".

**Option A (new-year reset)**
- Primary text: `Five Founder's Formula minis for $89, valued at $99. A simple way to try a Sunshine Coast skincare range made with Australian native botanicals before you commit to full sizes. A small reset for the new year.`
- Headline: `5 minis for $89`
- Description: `Try five before you commit`
- Call to action: Shop now

**Option B (treat yourself)**
- Primary text: `Christmas is done. This one is for you. Five Founder's Formula minis for $89, valued at $99, from a Sunshine Coast brand that uses Australian native botanicals.`
- Headline: `5 skincare minis, $89`
- Description: `A treat for the new year`
- Call to action: Shop now

**Alternate hooks (first line only)**
- `New year, simple routine. Five minis, $89.`
- `Not sure which serum suits you? Try five.`
- `Spent on everyone else? Here is one for you.`

**URL parameters:** `utm_source=facebook&utm_medium=paid&utm_campaign=ny2026-kit`

## Claims to avoid and facts to confirm

- No cure, treatment or guaranteed-result claims, no "anti-ageing" promises. The copy says nothing about what the products do to skin.
- No discount wording. No discount is offered.
- The November copy used "free shipping over $50" and "Afterpay at checkout". The December organic captions dropped both. Leave them out unless you reconfirm them on the live checkout, then add them as a last line.
- "Valued at $99" needs reconfirming on the live product page and with Founder's Formula before launch.

## Image

Made on 20 Dec 2026: `public/marketing/2026-12/best-sellers-discovery-kit-newyear.jpg` (1080 x 1350). It reuses the November base photo (`public/marketing/2026-11/best-sellers-discovery-kit.jpg`) with a new dark green band reading **5 minis, $89** over **Try five before you commit**, in place of the Christmas line "A gift under $100". The price stays on the image, since its absence was the likely cause of the November result. Placements: Facebook Feed and Instagram Feed only, so the band is not cropped. Before launch, check the five bottles match the real kit contents and packaging, since the photo looks staged and may be a generated image.

## Ads Manager setup

Same build as the November setup sheet in [2026-11-founders-formula.md](2026-11-founders-formula.md) (section "Ads Manager setup sheet"). Differences for this ad:

1. New campaign `LMG | NY2026 | Sales-AddToCart`, objective Sales. Do not reuse the November campaign.
2. Ad set `Retarget | Viewers 30d | Kit`: Website conversions, Add to cart event, $5 a day, 26 Dec to 8 Jan, Australia, 18+. Custom Audience: Website, ViewContent, last 30 days. Check its size first. It is small (a few hundred people), so expect limited delivery and a rising frequency. Exclude people who have purchased if that audience exists.
3. Ad `Kit | NY reset | image`: Option A copy, the new image, the link above with the UTM parameters.
4. Cold ad set `Cold | AU | Advantage+ | Kit` (add only after about 5 days, if the retargeting ad set has add to carts): same settings, Advantage+ audience, exclude the retargeting audience.
5. Leave the old November campaigns switched off. Turn off multi-advertiser ads and Advantage+ creative enhancements, as before.

## Before activating

1. Open the Kit product page on a phone as a cold visitor and check the price, what is inside, and the Add to cart button.
2. Do one real add to cart and checkout, then refund, to confirm AddToCart and InitiateCheckout arrive (see [stripe-testing notes in the November plan](2026-11-founders-formula.md)). Clear the cart afterwards.
3. Ask Founder's Formula to confirm they dispatch orders promptly after Christmas, and tell them the ad starts on 26 Dec.
4. Submit the ad on Wed 23 Dec. Skincare ads get stricter review, so allow a day or two. Check for a rejection before 26 Dec.

## Results

Fill this in after the run: spend, reach, add to carts, purchases, cost per purchase and revenue for each ad set. Log the finding in [experiments.md](../social/experiments.md).
