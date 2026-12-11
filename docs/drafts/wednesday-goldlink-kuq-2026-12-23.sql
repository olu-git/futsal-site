-- APPLIED RECEIPT: 12 December 2026. Do not rerun.
-- All seven assignments verified in production after publication.
-- Other fixtures, results and season pairings matched the pre-update fingerprints.
BEGIN;
SET LOCAL lock_timeout = '5s';
SET LOCAL statement_timeout = '30s';
LOCK TABLE public.fixtures, public.result_versions, public.fixture_change_sets IN SHARE ROW EXCLUSIVE MODE;

CREATE TEMP TABLE fis_swap_baseline ON COMMIT DROP AS
SELECT * FROM (VALUES
  ('da1437ac-a241-482c-97c9-3a17613f7204'::uuid, '2026-12-23'::date, '19:00:00'::time, 1, 9, 5, 'b3be09fa-1f9e-4501-be80-ae0346804d31'::uuid, '5b5d3141-f8b7-481e-9e97-9407d8f224b9'::uuid),
  ('edb2ba0e-964c-4d49-9d75-d9c2bc6e516b'::uuid, '2026-12-23'::date, '19:00:00'::time, 2, 9, 4, 'a4eb0d33-ec37-42c2-bb83-b25ac1f046b5'::uuid, '92b8f805-41b1-446a-b843-6f7cc7083e90'::uuid),
  ('d5d695c3-d26a-4b72-8638-1a2dd36ca8a2'::uuid, '2026-12-23'::date, '19:40:00'::time, 1, 9, 4, 'b7102a75-a3ad-488c-b16e-f6da36e7f7ba'::uuid, 'bf6a7c6e-83e0-4d6d-8354-9a89ab679eb3'::uuid),
  ('83b3127c-431d-4f83-bdce-65a3a36ff467'::uuid, '2026-12-23'::date, '19:40:00'::time, 2, 9, 9, '8f0b3cd6-a819-411e-b08c-b57a3c9367fe'::uuid, 'a7306808-977f-496c-8f6c-3141529ca76c'::uuid),
  ('d3b3ee07-53b7-48c2-9e93-36d49600190e'::uuid, '2026-12-23'::date, '20:20:00'::time, 1, 9, 4, '435af587-f6ea-5030-a097-94ad466481c2'::uuid, '3a2cbf2d-326d-4a3b-bd94-56ac4f46a999'::uuid),
  ('a5649a38-42b2-40ec-93a4-32305b30911d'::uuid, '2026-12-23'::date, '20:20:00'::time, 2, 9, 2, '8902231b-a7f3-474b-96da-c8b3ac09c74b'::uuid, '2c8b11cb-0809-475a-a9e8-d39834c41ccb'::uuid),
  ('0a26f246-5bf5-4a0f-b040-44f68e4658c6'::uuid, '2026-12-23'::date, '21:00:00'::time, 1, 9, 2, 'bafe147f-c3ac-4285-8159-f8e13a06e067'::uuid, 'b4b3cb39-f59c-4ea3-b176-8e637bfb7e8b'::uuid),
  ('1fc859bb-e6c9-4812-a16b-7b3fdbe2429f'::uuid, '2027-05-05'::date, '19:00:00'::time, 1, 26, 7, 'bf6a7c6e-83e0-4d6d-8354-9a89ab679eb3'::uuid, '435af587-f6ea-5030-a097-94ad466481c2'::uuid),
  ('bf6bc0ee-38d8-4dc6-9cd9-723a7782fc9c'::uuid, '2027-05-05'::date, '19:00:00'::time, 2, 26, 5, 'b7102a75-a3ad-488c-b16e-f6da36e7f7ba'::uuid, 'a7306808-977f-496c-8f6c-3141529ca76c'::uuid),
  ('e0344891-dd70-4444-a172-7a2fc23342b2'::uuid, '2027-05-05'::date, '19:40:00'::time, 1, 26, 9, '8902231b-a7f3-474b-96da-c8b3ac09c74b'::uuid, 'b4b3cb39-f59c-4ea3-b176-8e637bfb7e8b'::uuid),
  ('50cea693-be06-4966-9c21-52450e069bab'::uuid, '2027-05-05'::date, '19:40:00'::time, 2, 26, 4, '92b8f805-41b1-446a-b843-6f7cc7083e90'::uuid, 'b3be09fa-1f9e-4501-be80-ae0346804d31'::uuid),
  ('5fd6aa57-6b0d-4957-9b5b-a12cad0f22f1'::uuid, '2027-05-05'::date, '20:20:00'::time, 1, 26, 4, '8f0b3cd6-a819-411e-b08c-b57a3c9367fe'::uuid, '3a2cbf2d-326d-4a3b-bd94-56ac4f46a999'::uuid),
  ('90e5b207-a33d-446a-a62a-30ea3cbe4692'::uuid, '2027-05-05'::date, '20:20:00'::time, 2, 26, 2, 'a4eb0d33-ec37-42c2-bb83-b25ac1f046b5'::uuid, '5b5d3141-f8b7-481e-9e97-9407d8f224b9'::uuid),
  ('fee4560e-37a6-432b-8d66-e1edc640d967'::uuid, '2027-05-05'::date, '21:00:00'::time, 1, 26, 4, '2c8b11cb-0809-475a-a9e8-d39834c41ccb'::uuid, 'bafe147f-c3ac-4285-8159-f8e13a06e067'::uuid)
) AS b(id, match_date, kickoff_time, court, round_number, schedule_version, home_team_id, away_team_id);

CREATE TEMP TABLE fis_swap_targets ON COMMIT DROP AS
SELECT * FROM (VALUES
  ('da1437ac-a241-482c-97c9-3a17613f7204'::uuid, 'b7102a75-a3ad-488c-b16e-f6da36e7f7ba'::uuid, 'bf6a7c6e-83e0-4d6d-8354-9a89ab679eb3'::uuid),
  ('edb2ba0e-964c-4d49-9d75-d9c2bc6e516b'::uuid, '8902231b-a7f3-474b-96da-c8b3ac09c74b'::uuid, '2c8b11cb-0809-475a-a9e8-d39834c41ccb'::uuid),
  ('d5d695c3-d26a-4b72-8638-1a2dd36ca8a2'::uuid, '92b8f805-41b1-446a-b843-6f7cc7083e90'::uuid, 'b3be09fa-1f9e-4501-be80-ae0346804d31'::uuid),
  ('83b3127c-431d-4f83-bdce-65a3a36ff467'::uuid, 'a4eb0d33-ec37-42c2-bb83-b25ac1f046b5'::uuid, '5b5d3141-f8b7-481e-9e97-9407d8f224b9'::uuid),
  ('a5649a38-42b2-40ec-93a4-32305b30911d'::uuid, '8f0b3cd6-a819-411e-b08c-b57a3c9367fe'::uuid, 'a7306808-977f-496c-8f6c-3141529ca76c'::uuid),
  ('50cea693-be06-4966-9c21-52450e069bab'::uuid, 'b3be09fa-1f9e-4501-be80-ae0346804d31'::uuid, '5b5d3141-f8b7-481e-9e97-9407d8f224b9'::uuid),
  ('90e5b207-a33d-446a-a62a-30ea3cbe4692'::uuid, 'a4eb0d33-ec37-42c2-bb83-b25ac1f046b5'::uuid, '92b8f805-41b1-446a-b843-6f7cc7083e90'::uuid)
) AS t(id, home_team_id, away_team_id);

DO $$
DECLARE
  edition constant uuid := 'be008d39-f175-45c1-a232-2148d84b1cf9';
BEGIN
  IF (SELECT count(*) FROM public.fixtures f
      WHERE f.competition_season_id = edition
        AND f.match_date IN ('2026-12-23', '2027-05-05')
        AND f.stage = 'regular_season'
        AND f.publication_state = 'published' AND f.schedule_status = 'scheduled') <> 14
     OR EXISTS (
       SELECT 1 FROM fis_swap_baseline b LEFT JOIN public.fixtures f USING (id)
       WHERE ROW(f.competition_season_id, f.match_date, f.kickoff_time, f.court, f.round_number,
                 f.schedule_version, f.home_team_id, f.away_team_id)
          IS DISTINCT FROM ROW(edition, b.match_date, b.kickoff_time, b.court, b.round_number,
                               b.schedule_version, b.home_team_id, b.away_team_id)
          OR f.stage <> 'regular_season' OR f.publication_state <> 'published'
          OR f.schedule_status <> 'scheduled'
     ) THEN
    RAISE EXCEPTION 'Published fixture baseline changed or swap already applied';
  END IF;

  IF EXISTS (SELECT 1 FROM public.result_versions r JOIN fis_swap_targets t ON t.id = r.fixture_id) THEN
    RAISE EXCEPTION 'Result work exists for a target fixture';
  END IF;

  IF EXISTS (SELECT 1 FROM public.fixture_change_sets
             WHERE competition_season_id = edition AND status IN ('draft', 'pending_review')) THEN
    RAISE EXCEPTION 'Review pending Wednesday fixture sets before applying this fallback';
  END IF;
END $$;

UPDATE public.fixtures f SET publication_state = 'draft'
FROM fis_swap_targets t WHERE f.id = t.id;

UPDATE public.fixtures f
SET home_team_id = t.home_team_id, away_team_id = t.away_team_id, publication_state = 'published'
FROM fis_swap_targets t WHERE f.id = t.id;

DO $$
BEGIN
  IF (SELECT count(*) FROM fis_swap_targets t JOIN public.fixtures f USING (id)
      WHERE f.home_team_id = t.home_team_id AND f.away_team_id = t.away_team_id
        AND f.publication_state = 'published' AND f.schedule_status = 'scheduled') <> 7 THEN
    RAISE EXCEPTION 'Published fixture updates did not match the reviewed plan';
  END IF;
END $$;

COMMIT;
