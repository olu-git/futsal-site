-- APPLIED RECEIPT: 14 December 2026. Do not rerun.
-- All seven Wednesday assignments verified in production.
-- Other fixture rows, results and season pairings matched pre-update fingerprints.
BEGIN;
SET LOCAL lock_timeout = '5s';
SET LOCAL statement_timeout = '30s';
LOCK TABLE public.fixtures, public.result_versions, public.fixture_change_sets IN SHARE ROW EXCLUSIVE MODE;

CREATE TEMP TABLE fis_swap_baseline ON COMMIT DROP AS
SELECT * FROM (VALUES
  ('828817f8-47d1-4e40-95a4-e0ef75570468'::uuid, '2026-12-16'::date, '19:00:00'::time, 1, 8, 2, '3a2cbf2d-326d-4a3b-bd94-56ac4f46a999'::uuid, 'b7102a75-a3ad-488c-b16e-f6da36e7f7ba'::uuid),
  ('7274937f-5d2e-45f6-9f64-2c28dcd0803d'::uuid, '2026-12-16'::date, '19:00:00'::time, 2, 8, 4, '92b8f805-41b1-446a-b843-6f7cc7083e90'::uuid, '5b5d3141-f8b7-481e-9e97-9407d8f224b9'::uuid),
  ('32592fed-adb6-4622-87f9-db61a2d61a4a'::uuid, '2026-12-16'::date, '19:40:00'::time, 1, 8, 4, '8f0b3cd6-a819-411e-b08c-b57a3c9367fe'::uuid, 'bf6a7c6e-83e0-4d6d-8354-9a89ab679eb3'::uuid),
  ('4c754f54-88ad-4f49-8357-96036e3f57f8'::uuid, '2026-12-16'::date, '19:40:00'::time, 2, 8, 10, 'a7306808-977f-496c-8f6c-3141529ca76c'::uuid, 'b4b3cb39-f59c-4ea3-b176-8e637bfb7e8b'::uuid),
  ('79fc7811-5c80-43c3-b8ca-e891011acda5'::uuid, '2026-12-16'::date, '20:20:00'::time, 1, 8, 4, 'b3be09fa-1f9e-4501-be80-ae0346804d31'::uuid, '8902231b-a7f3-474b-96da-c8b3ac09c74b'::uuid),
  ('1fccbbd1-a17d-4526-ae21-7b85c3bcf7f6'::uuid, '2026-12-16'::date, '20:20:00'::time, 2, 8, 8, 'a4eb0d33-ec37-42c2-bb83-b25ac1f046b5'::uuid, '2c8b11cb-0809-475a-a9e8-d39834c41ccb'::uuid),
  ('90e1ad4e-ba87-444f-a043-701faac49180'::uuid, '2026-12-16'::date, '21:00:00'::time, 1, 8, 6, '435af587-f6ea-5030-a097-94ad466481c2'::uuid, 'bafe147f-c3ac-4285-8159-f8e13a06e067'::uuid),
  ('cf164c1d-68d7-4156-8be8-3c08ee3c5519'::uuid, '2027-01-13'::date, '19:00:00'::time, 1, 10, 10, '5b5d3141-f8b7-481e-9e97-9407d8f224b9'::uuid, '8902231b-a7f3-474b-96da-c8b3ac09c74b'::uuid),
  ('2d2d03ee-4b69-4b4d-bb4c-17aaee804747'::uuid, '2027-01-13'::date, '19:00:00'::time, 2, 10, 6, '435af587-f6ea-5030-a097-94ad466481c2'::uuid, 'b7102a75-a3ad-488c-b16e-f6da36e7f7ba'::uuid),
  ('f5fed81d-2486-4dd5-8d4f-2f0a6208efde'::uuid, '2027-01-13'::date, '19:40:00'::time, 1, 10, 8, 'bf6a7c6e-83e0-4d6d-8354-9a89ab679eb3'::uuid, 'a4eb0d33-ec37-42c2-bb83-b25ac1f046b5'::uuid),
  ('c895c938-17ab-48fb-b878-17916096dbf8'::uuid, '2027-01-13'::date, '19:40:00'::time, 2, 10, 4, '92b8f805-41b1-446a-b843-6f7cc7083e90'::uuid, '8f0b3cd6-a819-411e-b08c-b57a3c9367fe'::uuid),
  ('48968806-59fa-480a-9290-c537c92e0a7a'::uuid, '2027-01-13'::date, '20:20:00'::time, 1, 10, 6, 'b4b3cb39-f59c-4ea3-b176-8e637bfb7e8b'::uuid, '3a2cbf2d-326d-4a3b-bd94-56ac4f46a999'::uuid),
  ('cfca92d9-beb0-4986-9ca3-24c0de8ccb78'::uuid, '2027-01-13'::date, '20:20:00'::time, 2, 10, 10, '2c8b11cb-0809-475a-a9e8-d39834c41ccb'::uuid, 'a7306808-977f-496c-8f6c-3141529ca76c'::uuid),
  ('88e6f9f1-2c5a-4c70-90ed-62dcf5090c01'::uuid, '2027-01-13'::date, '21:00:00'::time, 1, 10, 3, 'bafe147f-c3ac-4285-8159-f8e13a06e067'::uuid, 'b3be09fa-1f9e-4501-be80-ae0346804d31'::uuid),
  ('124f212e-8f7f-4a46-824d-f85e0b8f9b5d'::uuid, '2027-02-10'::date, '19:00:00'::time, 1, 14, 4, 'bf6a7c6e-83e0-4d6d-8354-9a89ab679eb3'::uuid, '2c8b11cb-0809-475a-a9e8-d39834c41ccb'::uuid),
  ('bbdbbb96-0e77-43db-aa03-74bddf4945be'::uuid, '2027-02-10'::date, '19:00:00'::time, 2, 14, 4, '92b8f805-41b1-446a-b843-6f7cc7083e90'::uuid, 'b7102a75-a3ad-488c-b16e-f6da36e7f7ba'::uuid),
  ('f2c67944-3746-4c37-87a4-5b19fbc323bf'::uuid, '2027-02-10'::date, '19:40:00'::time, 1, 14, 4, '8902231b-a7f3-474b-96da-c8b3ac09c74b'::uuid, '8f0b3cd6-a819-411e-b08c-b57a3c9367fe'::uuid),
  ('e3e478c0-93c8-4235-a8d3-c52094c1c19b'::uuid, '2027-02-10'::date, '19:40:00'::time, 2, 14, 4, '435af587-f6ea-5030-a097-94ad466481c2'::uuid, '5b5d3141-f8b7-481e-9e97-9407d8f224b9'::uuid),
  ('b0fbb4e3-2c85-427e-98d5-0f9530f90867'::uuid, '2027-02-10'::date, '20:20:00'::time, 1, 14, 8, 'b3be09fa-1f9e-4501-be80-ae0346804d31'::uuid, 'b4b3cb39-f59c-4ea3-b176-8e637bfb7e8b'::uuid),
  ('b34d497d-6bcc-464f-8ba7-4b8620043e23'::uuid, '2027-02-10'::date, '20:20:00'::time, 2, 14, 6, 'a7306808-977f-496c-8f6c-3141529ca76c'::uuid, 'a4eb0d33-ec37-42c2-bb83-b25ac1f046b5'::uuid),
  ('6c98473c-48eb-45cf-bc97-7614b613f77a'::uuid, '2027-02-10'::date, '21:00:00'::time, 1, 14, 2, '3a2cbf2d-326d-4a3b-bd94-56ac4f46a999'::uuid, 'bafe147f-c3ac-4285-8159-f8e13a06e067'::uuid)
) AS b(id, match_date, kickoff_time, court, round_number, schedule_version, home_team_id, away_team_id);

CREATE TEMP TABLE fis_swap_targets ON COMMIT DROP AS
SELECT * FROM (VALUES
  ('828817f8-47d1-4e40-95a4-e0ef75570468'::uuid, '435af587-f6ea-5030-a097-94ad466481c2'::uuid, 'b7102a75-a3ad-488c-b16e-f6da36e7f7ba'::uuid),
  ('90e1ad4e-ba87-444f-a043-701faac49180'::uuid, '3a2cbf2d-326d-4a3b-bd94-56ac4f46a999'::uuid, 'bafe147f-c3ac-4285-8159-f8e13a06e067'::uuid),
  ('2d2d03ee-4b69-4b4d-bb4c-17aaee804747'::uuid, '3a2cbf2d-326d-4a3b-bd94-56ac4f46a999'::uuid, 'b7102a75-a3ad-488c-b16e-f6da36e7f7ba'::uuid),
  ('48968806-59fa-480a-9290-c537c92e0a7a'::uuid, 'b3be09fa-1f9e-4501-be80-ae0346804d31'::uuid, 'b4b3cb39-f59c-4ea3-b176-8e637bfb7e8b'::uuid),
  ('88e6f9f1-2c5a-4c70-90ed-62dcf5090c01'::uuid, '435af587-f6ea-5030-a097-94ad466481c2'::uuid, 'bafe147f-c3ac-4285-8159-f8e13a06e067'::uuid),
  ('b0fbb4e3-2c85-427e-98d5-0f9530f90867'::uuid, 'b4b3cb39-f59c-4ea3-b176-8e637bfb7e8b'::uuid, '3a2cbf2d-326d-4a3b-bd94-56ac4f46a999'::uuid),
  ('6c98473c-48eb-45cf-bc97-7614b613f77a'::uuid, 'bafe147f-c3ac-4285-8159-f8e13a06e067'::uuid, 'b3be09fa-1f9e-4501-be80-ae0346804d31'::uuid)
) AS t(id, home_team_id, away_team_id);

DO $$
DECLARE
  edition constant uuid := 'be008d39-f175-45c1-a232-2148d84b1cf9';
BEGIN
  IF (SELECT count(*) FROM public.fixtures f
      WHERE f.competition_season_id = edition
        AND f.match_date IN ('2026-12-16', '2027-01-13', '2027-02-10')
        AND f.stage = 'regular_season'
        AND f.publication_state = 'published' AND f.schedule_status = 'scheduled') <> 21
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
