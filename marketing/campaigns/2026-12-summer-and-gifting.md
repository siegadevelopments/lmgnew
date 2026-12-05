# December 2026: summer, small gifts and the new year

Organic campaign for the rest of December: 12 ideas, each with a Facebook and an Instagram caption (24 drafts).

- **Captions, images and schedule:** the source is [2026-12-summer-and-gifting.sql](2026-12-summer-and-gifting.sql). Run it once in the Supabase SQL Editor. It creates **drafts** only. An admin approves each draft in the Marketing tab, which pushes it to Buffer.
- **Why this shape:** the November campaign was all product posts and the Gift Set ad produced 254 cheap visits and no add-to-carts (see [2026-11-founders-formula.md](2026-11-founders-formula.md)). December moves toward education and lower-priced products. Paid ads are not part of this campaign.
- **Paid ads decision:** November spend was about $189 of the $800 cap, with no sales. Only run December ads once AddToCart registers in Events Manager, and test them on the under-$50 products first.

## Calendar

Instagram at 7:00pm and Facebook at 7:30pm, Melbourne time.

| Date | Idea | Type | Destination |
|---|---|---|---|
| Mon 7 Dec | Sun-smart summer guide | Education | Article: sun damage on mature skin |
| Wed 9 Dec | A Better Sun & Sea Cream, $32.95 | Product | `/products/sun-and-sea` |
| Fri 11 Dec | "What's in your summer bag?" | Community, soft product tag | `/products/natural-sun-balm-60g` |
| Mon 14 Dec | Gifts under $50, four vendors | Product | `/products` |
| Wed 16 Dec | Meet Lavvish (new vendor) | Vendor | `/vendors/lavvish` |
| Fri 18 Dec | Slow down before Christmas | Education | Article: managing stress |
| Mon 21 Dec | Pineapple and cucumber salad | Recipe | `/recipes/pineapple-and-cucumber-salad` |
| Wed 23 Dec | Discovery Kit, $89 | Product | `/products/best-sellers-discovery-kit` |
| Thu 24 Dec | No-bake mango pie, Christmas Eve question | Recipe, community | `/recipes/mango-passion-fruit-chia-pie-no-bake` |
| Mon 28 Dec | One small habit for the new year (sleep) | Education | Article: sound sleep routine |
| Tue 29 Dec | Healthy Ageing Starter Kit | Email sign-up | `/healthy-aging-starter-kit` |
| Wed 30 Dec | Relax & Nourish Body Oil, $74 | Product | `/products/relax-nourish-organic-body-oil-320` |

Nothing is posted on Christmas Day, Boxing Day or New Year's Eve.

**Ratio:** 7 education, recipe or community ideas against 5 product or vendor ideas (about 58% value, 42% commercial). That is above the 20% commercial guideline in `social-strategy.md`, chosen on purpose for the gifting month and to give new vendors exposure. Aim to pull it back toward 80/20 in January.

## Checks before approving drafts

1. **Facts:** captions only use what the catalogue, the product titles and the linked pages say. Most of these products have no description in the database, so confirm ingredients and details with each vendor if you add anything.
2. **Sunscreen wording:** posts 2 and 3 name zinc and tallow (from the product titles) and say nothing about SPF. Sunscreens are regulated in Australia, so add no protection claims unless the vendor supports them.
3. **Founder's Formula (post 8):** the Nov copy said "valued at $99" and "free shipping over $50" with Afterpay. The December caption drops the shipping and Afterpay lines. Reconfirm price and value on the live page before approving.
4. **Delivery:** none of the posts promise delivery before Christmas. Posts after about 18 Dec should stay that way unless a vendor confirms cut-off dates.
5. **Images:** all load (checked 5 Dec). Two article images use a path with a space (`/%20(1).uploads/...`), which loads, but approve those two posts and confirm the preview appears in Buffer. Some images are AI-generated (recipe thumbnails, the Starter Kit photo), so check you are happy to use them.
6. **Health wording:** posts 6 and 10 are general lifestyle information with a "not medical advice" line. Read them once before approving.
7. **Buffer:** the token copy in `.env.production` was rejected on 5 Dec. November's posts did reach Buffer, so the token in Vercel's settings probably still works, but it has not been tested. If approving a draft fails with an authentication error, replace the token in Vercel.

## Results

Fill this in after posting: reach, link clicks and add-to-carts for each post. Log any finding in [experiments.md](../social/experiments.md).
