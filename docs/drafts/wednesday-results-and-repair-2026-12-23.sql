-- APPLIED RECEIPT. Two corrected 23 December pairings/scores and six future repairs. Do not rerun.
-- All seven round scores and 26 matches per active team verified in production.
-- Kawsar FC v Umoja Stars is the unavoidable third completed meeting.
BEGIN;
SET LOCAL lock_timeout='5s';
SET LOCAL statement_timeout='30s';
LOCK TABLE public.fixtures, public.result_versions, public.fixture_change_sets IN SHARE ROW EXCLUSIVE MODE;

CREATE TEMP TABLE dec23_final_baseline ON COMMIT DROP AS SELECT * FROM (VALUES
  ('d5d695c3-d26a-4b72-8638-1a2dd36ca8a2'::uuid,'2026-12-23'::date,'19:00:00'::time,1,9,8,'92b8f805-41b1-446a-b843-6f7cc7083e90'::uuid,'b3be09fa-1f9e-4501-be80-ae0346804d31'::uuid),
  ('edb2ba0e-964c-4d49-9d75-d9c2bc6e516b'::uuid,'2026-12-23'::date,'19:00:00'::time,2,9,6,'8902231b-a7f3-474b-96da-c8b3ac09c74b'::uuid,'2c8b11cb-0809-475a-a9e8-d39834c41ccb'::uuid),
  ('da1437ac-a241-482c-97c9-3a17613f7204'::uuid,'2026-12-23'::date,'19:40:00'::time,1,9,9,'3a2cbf2d-326d-4a3b-bd94-56ac4f46a999'::uuid,'bf6a7c6e-83e0-4d6d-8354-9a89ab679eb3'::uuid),
  ('83b3127c-431d-4f83-bdce-65a3a36ff467'::uuid,'2026-12-23'::date,'19:40:00'::time,2,9,13,'5b5d3141-f8b7-481e-9e97-9407d8f224b9'::uuid,'435af587-f6ea-5030-a097-94ad466481c2'::uuid),
  ('d3b3ee07-53b7-48c2-9e93-36d49600190e'::uuid,'2026-12-23'::date,'20:20:00'::time,1,9,6,'a7306808-977f-496c-8f6c-3141529ca76c'::uuid,'bafe147f-c3ac-4285-8159-f8e13a06e067'::uuid),
  ('a5649a38-42b2-40ec-93a4-32305b30911d'::uuid,'2026-12-23'::date,'20:20:00'::time,2,9,6,'8f0b3cd6-a819-411e-b08c-b57a3c9367fe'::uuid,'b7102a75-a3ad-488c-b16e-f6da36e7f7ba'::uuid),
  ('0a26f246-5bf5-4a0f-b040-44f68e4658c6'::uuid,'2026-12-23'::date,'21:00:00'::time,1,9,4,'a4eb0d33-ec37-42c2-bb83-b25ac1f046b5'::uuid,'b4b3cb39-f59c-4ea3-b176-8e637bfb7e8b'::uuid),
  ('124f212e-8f7f-4a46-824d-f85e0b8f9b5d'::uuid,'2027-02-10'::date,'19:00:00'::time,1,14,4,'bf6a7c6e-83e0-4d6d-8354-9a89ab679eb3'::uuid,'2c8b11cb-0809-475a-a9e8-d39834c41ccb'::uuid),
  ('bbdbbb96-0e77-43db-aa03-74bddf4945be'::uuid,'2027-02-10'::date,'19:00:00'::time,2,14,4,'92b8f805-41b1-446a-b843-6f7cc7083e90'::uuid,'b7102a75-a3ad-488c-b16e-f6da36e7f7ba'::uuid),
  ('f2c67944-3746-4c37-87a4-5b19fbc323bf'::uuid,'2027-02-10'::date,'19:40:00'::time,1,14,4,'8902231b-a7f3-474b-96da-c8b3ac09c74b'::uuid,'8f0b3cd6-a819-411e-b08c-b57a3c9367fe'::uuid),
  ('e3e478c0-93c8-4235-a8d3-c52094c1c19b'::uuid,'2027-02-10'::date,'19:40:00'::time,2,14,4,'435af587-f6ea-5030-a097-94ad466481c2'::uuid,'5b5d3141-f8b7-481e-9e97-9407d8f224b9'::uuid),
  ('b0fbb4e3-2c85-427e-98d5-0f9530f90867'::uuid,'2027-02-10'::date,'20:20:00'::time,1,14,10,'b4b3cb39-f59c-4ea3-b176-8e637bfb7e8b'::uuid,'3a2cbf2d-326d-4a3b-bd94-56ac4f46a999'::uuid),
  ('b34d497d-6bcc-464f-8ba7-4b8620043e23'::uuid,'2027-02-10'::date,'20:20:00'::time,2,14,6,'a7306808-977f-496c-8f6c-3141529ca76c'::uuid,'a4eb0d33-ec37-42c2-bb83-b25ac1f046b5'::uuid),
  ('6c98473c-48eb-45cf-bc97-7614b613f77a'::uuid,'2027-02-10'::date,'21:00:00'::time,1,14,4,'bafe147f-c3ac-4285-8159-f8e13a06e067'::uuid,'b3be09fa-1f9e-4501-be80-ae0346804d31'::uuid),
  ('197f16d0-9812-4afc-b66f-943f4783e3b5'::uuid,'2027-02-17'::date,'19:00:00'::time,1,15,8,'a7306808-977f-496c-8f6c-3141529ca76c'::uuid,'bf6a7c6e-83e0-4d6d-8354-9a89ab679eb3'::uuid),
  ('5005c480-7123-4d12-891d-4d54f7bf0d53'::uuid,'2027-02-17'::date,'19:00:00'::time,2,15,6,'b3be09fa-1f9e-4501-be80-ae0346804d31'::uuid,'b7102a75-a3ad-488c-b16e-f6da36e7f7ba'::uuid),
  ('bda97b2d-5196-4025-b7b6-1286019044a3'::uuid,'2027-02-17'::date,'19:40:00'::time,1,15,6,'2c8b11cb-0809-475a-a9e8-d39834c41ccb'::uuid,'8f0b3cd6-a819-411e-b08c-b57a3c9367fe'::uuid),
  ('d9615755-a320-4d7c-9e24-ca757061c465'::uuid,'2027-02-17'::date,'19:40:00'::time,2,15,6,'92b8f805-41b1-446a-b843-6f7cc7083e90'::uuid,'b4b3cb39-f59c-4ea3-b176-8e637bfb7e8b'::uuid),
  ('61ba3021-fc12-4087-aa4a-52efed5c1adc'::uuid,'2027-02-17'::date,'20:20:00'::time,1,15,4,'8902231b-a7f3-474b-96da-c8b3ac09c74b'::uuid,'a4eb0d33-ec37-42c2-bb83-b25ac1f046b5'::uuid),
  ('f968b731-4505-4e58-af0f-137ff6e8b5e0'::uuid,'2027-02-17'::date,'20:20:00'::time,2,15,6,'3a2cbf2d-326d-4a3b-bd94-56ac4f46a999'::uuid,'5b5d3141-f8b7-481e-9e97-9407d8f224b9'::uuid),
  ('2592c1a9-d55b-4a53-a84a-b541907361f1'::uuid,'2027-02-17'::date,'21:00:00'::time,1,15,4,'bafe147f-c3ac-4285-8159-f8e13a06e067'::uuid,'435af587-f6ea-5030-a097-94ad466481c2'::uuid),
  ('9a73d3ec-b024-4407-96fe-99a88536f8d6'::uuid,'2027-03-03'::date,'19:00:00'::time,1,17,4,'5b5d3141-f8b7-481e-9e97-9407d8f224b9'::uuid,'2c8b11cb-0809-475a-a9e8-d39834c41ccb'::uuid),
  ('eb15f5b9-9388-484a-8720-13cd1b5e6483'::uuid,'2027-03-03'::date,'19:00:00'::time,2,17,8,'435af587-f6ea-5030-a097-94ad466481c2'::uuid,'a7306808-977f-496c-8f6c-3141529ca76c'::uuid),
  ('077a0947-9191-4402-9610-cb67e6362070'::uuid,'2027-03-03'::date,'19:40:00'::time,1,17,6,'92b8f805-41b1-446a-b843-6f7cc7083e90'::uuid,'bf6a7c6e-83e0-4d6d-8354-9a89ab679eb3'::uuid),
  ('9a75d1f6-f67e-4525-8805-83b2b9591a20'::uuid,'2027-03-03'::date,'19:40:00'::time,2,17,4,'a4eb0d33-ec37-42c2-bb83-b25ac1f046b5'::uuid,'b3be09fa-1f9e-4501-be80-ae0346804d31'::uuid),
  ('a19afe65-11ca-4691-8cd9-8fd876abf71e'::uuid,'2027-03-03'::date,'20:20:00'::time,1,17,2,'3a2cbf2d-326d-4a3b-bd94-56ac4f46a999'::uuid,'8f0b3cd6-a819-411e-b08c-b57a3c9367fe'::uuid),
  ('1e36ef0a-f446-4eaf-be64-c4dc79b730db'::uuid,'2027-03-03'::date,'20:20:00'::time,2,17,4,'b4b3cb39-f59c-4ea3-b176-8e637bfb7e8b'::uuid,'b7102a75-a3ad-488c-b16e-f6da36e7f7ba'::uuid),
  ('ec4fe51b-4516-465b-afcb-56a7df9d8f7e'::uuid,'2027-03-03'::date,'21:00:00'::time,1,17,4,'bafe147f-c3ac-4285-8159-f8e13a06e067'::uuid,'8902231b-a7f3-474b-96da-c8b3ac09c74b'::uuid)
) AS b(id,match_date,kickoff_time,court,round_number,schedule_version,home_team_id,away_team_id);

CREATE TEMP TABLE dec23_final_targets ON COMMIT DROP AS SELECT * FROM (VALUES
  ('da1437ac-a241-482c-97c9-3a17613f7204'::uuid,'a7306808-977f-496c-8f6c-3141529ca76c'::uuid,'bf6a7c6e-83e0-4d6d-8354-9a89ab679eb3'::uuid),
  ('d3b3ee07-53b7-48c2-9e93-36d49600190e'::uuid,'3a2cbf2d-326d-4a3b-bd94-56ac4f46a999'::uuid,'bafe147f-c3ac-4285-8159-f8e13a06e067'::uuid),
  ('b34d497d-6bcc-464f-8ba7-4b8620043e23'::uuid,'b3be09fa-1f9e-4501-be80-ae0346804d31'::uuid,'a4eb0d33-ec37-42c2-bb83-b25ac1f046b5'::uuid),
  ('6c98473c-48eb-45cf-bc97-7614b613f77a'::uuid,'bafe147f-c3ac-4285-8159-f8e13a06e067'::uuid,'a7306808-977f-496c-8f6c-3141529ca76c'::uuid),
  ('197f16d0-9812-4afc-b66f-943f4783e3b5'::uuid,'8902231b-a7f3-474b-96da-c8b3ac09c74b'::uuid,'bf6a7c6e-83e0-4d6d-8354-9a89ab679eb3'::uuid),
  ('61ba3021-fc12-4087-aa4a-52efed5c1adc'::uuid,'a7306808-977f-496c-8f6c-3141529ca76c'::uuid,'a4eb0d33-ec37-42c2-bb83-b25ac1f046b5'::uuid),
  ('9a75d1f6-f67e-4525-8805-83b2b9591a20'::uuid,'a4eb0d33-ec37-42c2-bb83-b25ac1f046b5'::uuid,'8902231b-a7f3-474b-96da-c8b3ac09c74b'::uuid),
  ('ec4fe51b-4516-465b-afcb-56a7df9d8f7e'::uuid,'bafe147f-c3ac-4285-8159-f8e13a06e067'::uuid,'b3be09fa-1f9e-4501-be80-ae0346804d31'::uuid)
) AS t(id,home_team_id,away_team_id);

CREATE TEMP TABLE dec23_final_scores ON COMMIT DROP AS SELECT * FROM (VALUES
  ('da1437ac-a241-482c-97c9-3a17613f7204'::uuid,3,5),
  ('d3b3ee07-53b7-48c2-9e93-36d49600190e'::uuid,8,4)
) AS s(id,home_score,away_score);

DO $$
DECLARE
  edition constant uuid := 'be008d39-f175-45c1-a232-2148d84b1cf9';
  changed integer;
BEGIN
  IF (SELECT count(*) FROM public.fixtures f
      WHERE f.competition_season_id=edition AND f.match_date IN ('2026-12-23','2027-02-10','2027-02-17','2027-03-03')
      AND f.stage='regular_season' AND f.publication_state='published' AND f.schedule_status='scheduled') <> 28
     OR EXISTS (SELECT 1 FROM dec23_final_baseline b LEFT JOIN public.fixtures f USING(id)
       WHERE ROW(f.competition_season_id,f.match_date,f.kickoff_time,f.court,f.round_number,
         f.schedule_version,f.home_team_id,f.away_team_id,f.stage,f.publication_state,f.schedule_status)
       IS DISTINCT FROM ROW(edition,b.match_date,b.kickoff_time,b.court,b.round_number,
         b.schedule_version,b.home_team_id,b.away_team_id,'regular_season'::text,'published'::text,'scheduled'::text)) THEN
    RAISE EXCEPTION 'Published schedule baseline changed or transaction already applied';
  END IF;
  IF EXISTS (SELECT 1 FROM public.result_versions r JOIN dec23_final_targets t ON t.id=r.fixture_id)
     OR EXISTS (SELECT 1 FROM public.fixture_change_sets WHERE competition_season_id=edition AND status IN ('draft','pending_review')) THEN
    RAISE EXCEPTION 'Existing result work or pending fixture review requires inspection';
  END IF;

  UPDATE public.fixtures f SET publication_state='draft' FROM dec23_final_targets t WHERE f.id=t.id;
  UPDATE public.fixtures f SET home_team_id=t.home_team_id,away_team_id=t.away_team_id,
    publication_state='published' FROM dec23_final_targets t WHERE f.id=t.id;
  GET DIAGNOSTICS changed=ROW_COUNT;
  IF changed<>8 THEN RAISE EXCEPTION 'Expected eight fixture updates'; END IF;

  INSERT INTO public.result_versions(fixture_id,revision,status,home_score,away_score)
  SELECT id,1,'published',home_score,away_score FROM dec23_final_scores;
  GET DIAGNOSTICS changed=ROW_COUNT;
  IF changed<>2 THEN RAISE EXCEPTION 'Expected two results'; END IF;
END $$;

COMMIT;
