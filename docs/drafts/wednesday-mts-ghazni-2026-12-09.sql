-- APPLIED RECEIPT: 9 December fixture change. DO NOT RERUN.
-- Ghazni United vs Goldlink Up stays hidden until the separately requested award.
BEGIN;
SET LOCAL lock_timeout = '5s';
LOCK TABLE public.fixtures, public.result_versions, public.fixture_change_sets IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE swap_plan ON COMMIT DROP AS
SELECT * FROM (VALUES
  ('ae42eb61-f8f5-4d11-beab-f2fe7654ef2a'::uuid, 9, 'b3be09fa-1f9e-4501-be80-ae0346804d31'::uuid, 'a4eb0d33-ec37-42c2-bb83-b25ac1f046b5'::uuid, 'b4b3cb39-f59c-4ea3-b176-8e637bfb7e8b'::uuid, 'b3be09fa-1f9e-4501-be80-ae0346804d31'::uuid),
  ('0c6008ac-ac84-421b-9ae6-7a7e42ae77c9'::uuid, 9, '8902231b-a7f3-474b-96da-c8b3ac09c74b'::uuid, 'b4b3cb39-f59c-4ea3-b176-8e637bfb7e8b'::uuid, '8902231b-a7f3-474b-96da-c8b3ac09c74b'::uuid, 'a4eb0d33-ec37-42c2-bb83-b25ac1f046b5'::uuid),
  ('608bd35f-7bde-44dc-af2a-a07dc68167a5'::uuid, 4, 'a4eb0d33-ec37-42c2-bb83-b25ac1f046b5'::uuid, '8902231b-a7f3-474b-96da-c8b3ac09c74b'::uuid, 'b3be09fa-1f9e-4501-be80-ae0346804d31'::uuid, 'a4eb0d33-ec37-42c2-bb83-b25ac1f046b5'::uuid),
  ('c5d27254-8051-42ac-8339-2ccf8206f9d6'::uuid, 5, 'b4b3cb39-f59c-4ea3-b176-8e637bfb7e8b'::uuid, 'b3be09fa-1f9e-4501-be80-ae0346804d31'::uuid, '8902231b-a7f3-474b-96da-c8b3ac09c74b'::uuid, 'b4b3cb39-f59c-4ea3-b176-8e637bfb7e8b'::uuid)
) AS p(id, version, old_home, old_away, new_home, new_away);
DO $$ BEGIN
  IF (SELECT count(*) FROM swap_plan p JOIN public.fixtures f USING(id)
      WHERE (f.schedule_version, f.home_team_id, f.away_team_id) =
            (p.version, p.old_home, p.old_away)) <> 4
    OR EXISTS (SELECT 1 FROM public.result_versions r JOIN swap_plan p ON p.id=r.fixture_id)
    OR EXISTS (SELECT 1 FROM public.fixture_change_sets
               WHERE competition_season_id='be008d39-f175-45c1-a232-2148d84b1cf9'
                 AND status IN ('draft','pending_review'))
  THEN RAISE EXCEPTION 'Fixture baseline changed or other work exists'; END IF;
END $$;
UPDATE public.fixtures f SET home_team_id=p.new_home, away_team_id=p.new_away
FROM swap_plan p WHERE f.id=p.id;
COMMIT;
