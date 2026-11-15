ALTER TABLE public.cages DROP CONSTRAINT cages_label_check;
ALTER TABLE public.cages ADD CONSTRAINT cages_label_check CHECK (label IN ('1', '2', '3', '4')) NOT VALID;
ALTER TABLE public.tiers DROP CONSTRAINT tiers_level_check;
ALTER TABLE public.tiers ADD CONSTRAINT tiers_level_check CHECK (level IN ('1', '2', '3', '4', '5', '6', '7', '8', '9', '10', '11', '12', '13', '14', '15', '16', '17', '18', '19', '20', '21', '22', '23', '24', '25')) NOT VALID;
ALTER TABLE public.feed_stock DROP CONSTRAINT feed_stock_feed_type_check;
ALTER TABLE public.feed_usage DROP CONSTRAINT feed_usage_feed_type_check;

CREATE OR REPLACE FUNCTION public.create_pen_layout() RETURNS trigger
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE side_label text; box_number integer; side_id uuid;
BEGIN
  FOREACH side_label IN ARRAY ARRAY['1', '2', '3', '4'] LOOP
    INSERT INTO public.cages(user_id, pen_id, label)
    VALUES (NEW.user_id, NEW.id, side_label)
    RETURNING id INTO side_id;
    FOR box_number IN 1..25 LOOP
      INSERT INTO public.tiers(user_id, cage_id, pen_id, level)
      VALUES (NEW.user_id, side_id, NEW.id, box_number::text);
    END LOOP;
  END LOOP;
  RETURN NEW;
END;
$$;