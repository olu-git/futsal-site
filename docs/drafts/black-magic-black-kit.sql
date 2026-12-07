-- APPLIED RECEIPT: Black Magic black kit. DO NOT RERUN.
BEGIN;
DO $$
BEGIN
  UPDATE public.teams
  SET kit_colour = '#111111', profile_version = profile_version + 1
  WHERE id = '38580a95-ab89-5ddd-a71d-c31ed05de4bd'
    AND name = 'Black Magic' AND status = 'active' AND kit_colour IS NULL
    AND competition_season_id = '62ce7ec9-459e-4acf-bec5-c6734a3199ef'
    AND profile_version = 2 AND updated_at = '2026-11-24 12:41:52.86085+00';
  IF NOT FOUND THEN
    RAISE EXCEPTION 'Black Magic profile changed';
  END IF;
END $$;
COMMIT;
