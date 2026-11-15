ALTER TABLE public.feed_usage ADD COLUMN kg_per_bag numeric NOT NULL DEFAULT 25;
UPDATE public.feed_usage SET kg_per_bag = 25 WHERE kg_per_bag IS NULL;
COMMENT ON COLUMN public.feed_usage.kg IS 'DEPRECATED: replaced for new app entry by bags multiplied by kg_per_bag; retained for stock calculations and historical usage';