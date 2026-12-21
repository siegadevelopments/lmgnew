-- ============================================================
-- Migration: track Stripe disputes (chargebacks) on orders
--
-- Run BEFORE deploying the stripe-webhook version that handles charge.dispute.created.
-- Also add the "charge.dispute.created" event to the Stripe webhook endpoint.
--
-- disputed_cents: amount of the charge already reversed from vendor earnings because of a
--   dispute, so a replayed webhook can't reverse it twice.
--
-- Safe to run more than once.
-- ============================================================

ALTER TABLE public.orders ADD COLUMN IF NOT EXISTS disputed_cents INTEGER NOT NULL DEFAULT 0;
