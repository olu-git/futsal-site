-- APPLIED RECEIPT: Seven Monday 14 December 2026 results. Do not rerun.
-- Verified in production. Existing results and fixture rows remained unchanged.
BEGIN;
SET LOCAL lock_timeout='5s';
SET LOCAL statement_timeout='30s';
LOCK TABLE public.fixtures, public.result_versions, public.competition_seasons IN SHARE ROW EXCLUSIVE MODE;

CREATE TEMP TABLE mon14_scores ON COMMIT DROP AS SELECT * FROM (VALUES
  ('8ab28778-5725-4be5-b88e-794852824890'::uuid,'8434b3b9-091d-4d8b-ab29-f857807d1c3b'::uuid,'ec502bdd-d24e-48cf-84fb-f27f11387fda'::uuid,'19:00:00'::time,1,8,7,3),
  ('c9aa418f-739a-4b83-a570-cc9d423a5ee7'::uuid,'8464062e-5897-4573-a075-d283236dd36c'::uuid,'3a9c1f75-ecbe-4c05-85b9-bacfd65fb7ff'::uuid,'19:00:00'::time,2,3,3,4),
  ('bce0ac25-6927-4323-b87c-528ad8df0892'::uuid,'38580a95-ab89-5ddd-a71d-c31ed05de4bd'::uuid,'544ff92b-0753-4e4f-9feb-bdcdf9c74a98'::uuid,'19:40:00'::time,1,4,7,4),
  ('ccb8339b-3c18-5aee-9a8e-48cf19904356'::uuid,'b78bd03e-1e87-4cf7-8a0e-409f5de92959'::uuid,'997291fd-33ff-40cc-9fd8-be732f6e07ca'::uuid,'19:40:00'::time,2,8,4,7),
  ('9458150f-5bec-45c0-ba25-9607f599326f'::uuid,'e5b8d7c3-89e1-430a-94b4-afd7b42cbe43'::uuid,'8c867565-d3f7-4445-b799-a2b0e15b510d'::uuid,'20:20:00'::time,1,4,12,2),
  ('de4973f9-da93-483f-93eb-ea4ad9c25d6b'::uuid,'f0402dd7-5aa2-4a6b-98ee-6d8663c6a76c'::uuid,'d16662f1-9520-4f2a-b30b-ede1db30f28d'::uuid,'20:20:00'::time,2,9,2,3),
  ('b069e6cb-89cc-4fc5-8bd9-abd2f1e0375b'::uuid,'44d7e359-957a-4b38-8a0a-40b698d609c9'::uuid,'0ad2ddbd-80e1-40f5-bb80-2e756a3d9419'::uuid,'21:00:00'::time,2,8,6,6)
) AS p(id,home_team_id,away_team_id,kickoff_time,court,schedule_version,home_score,away_score);

DO $$
DECLARE
  edition constant uuid := '62ce7ec9-459e-4acf-bec5-c6734a3199ef';
  written integer;
BEGIN
  IF NOT EXISTS (SELECT 1 FROM public.competition_seasons
      WHERE id=edition AND lifecycle='active' AND publication_state='published') THEN
    RAISE EXCEPTION 'Edition is not active and published';
  END IF;
  IF (SELECT count(*) FROM public.fixtures WHERE competition_season_id=edition
      AND match_date='2026-12-14' AND stage='regular_season'
      AND publication_state='published' AND schedule_status='scheduled') <> 7
     OR EXISTS (SELECT 1 FROM mon14_scores p LEFT JOIN public.fixtures f USING(id)
       WHERE ROW(f.competition_season_id,f.match_date,f.round_number,f.stage,f.publication_state,f.schedule_status,
         f.home_team_id,f.away_team_id,f.kickoff_time,f.court,f.schedule_version)
       IS DISTINCT FROM ROW(edition,'2026-12-14'::date,9,'regular_season'::text,'published'::text,'scheduled'::text,
         p.home_team_id,p.away_team_id,p.kickoff_time,p.court,p.schedule_version)) THEN
    RAISE EXCEPTION 'Fixture baseline changed';
  END IF;
  IF EXISTS (SELECT 1 FROM public.result_versions r JOIN mon14_scores p ON p.id=r.fixture_id) THEN
    RAISE EXCEPTION 'Result work already exists';
  END IF;

  INSERT INTO public.result_versions(fixture_id,revision,status,home_score,away_score)
  SELECT id,1,'published',home_score,away_score FROM mon14_scores;
  GET DIAGNOSTICS written=ROW_COUNT;
  IF written<>7 THEN RAISE EXCEPTION 'Expected seven scores'; END IF;
END $$;

COMMIT;
