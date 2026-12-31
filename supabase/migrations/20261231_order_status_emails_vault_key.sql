-- Order emails sent from the database used a Resend key that was written into the function body.
-- That key was committed to this repo and has since been revoked, so "shipped" and "delivered"
-- emails were being rejected. The key now comes from Vault (secret name: resend_api_key).
-- New-order emails are sent by the stripe-webhook function, so the database copies are removed.
-- Safe to run more than once. Add the Vault secret first.

begin;

do $$
declare
  def text;
begin
  if not exists (select 1 from vault.secrets where name = 'resend_api_key') then
    raise exception 'Add the Vault secret resend_api_key first';
  end if;

  select pg_get_functiondef('public.handle_order_item_notifications()'::regprocedure) into def;
  def := regexp_replace(
    def,
    'resend_api_key text := ''re_[A-Za-z0-9_]+'';',
    'resend_api_key text := (select decrypted_secret from vault.decrypted_secrets where name = ''resend_api_key'');'
  );
  if position('vault.decrypted_secrets' in def) = 0 then
    raise exception 'Key line not found in handle_order_item_notifications';
  end if;
  execute def;
end $$;

drop trigger if exists on_new_order_item on public.order_items;

drop trigger if exists on_order_item_notification on public.order_items;
create trigger on_order_item_notification
  after update of status on public.order_items
  for each row execute function public.handle_order_item_notifications();

commit;
