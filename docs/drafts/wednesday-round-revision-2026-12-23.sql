-- APPLIED RECEIPT: 23 December 2026. Do not rerun.
-- Organiser-approved round and 11 future repairs. Verified all 17 fixture updates,
-- both awarded scores, and preservation of prior results and directed pairing counts.
BEGIN;
SET LOCAL lock_timeout='5s';
SET LOCAL statement_timeout='30s';
LOCK TABLE public.fixtures, public.result_versions, public.fixture_change_sets IN SHARE ROW EXCLUSIVE MODE;

CREATE TEMP TABLE dec23_baseline ON COMMIT DROP AS SELECT * FROM (VALUES
  ('da1437ac-a241-482c-97c9-3a17613f7204'::uuid,'2026-12-23'::date,'19:00:00'::time,1,9,7,'b7102a75-a3ad-488c-b16e-f6da36e7f7ba'::uuid,'bf6a7c6e-83e0-4d6d-8354-9a89ab679eb3'::uuid),
  ('edb2ba0e-964c-4d49-9d75-d9c2bc6e516b'::uuid,'2026-12-23'::date,'19:00:00'::time,2,9,6,'8902231b-a7f3-474b-96da-c8b3ac09c74b'::uuid,'2c8b11cb-0809-475a-a9e8-d39834c41ccb'::uuid),
  ('d5d695c3-d26a-4b72-8638-1a2dd36ca8a2'::uuid,'2026-12-23'::date,'19:40:00'::time,1,9,6,'92b8f805-41b1-446a-b843-6f7cc7083e90'::uuid,'b3be09fa-1f9e-4501-be80-ae0346804d31'::uuid),
  ('83b3127c-431d-4f83-bdce-65a3a36ff467'::uuid,'2026-12-23'::date,'19:40:00'::time,2,9,11,'a4eb0d33-ec37-42c2-bb83-b25ac1f046b5'::uuid,'5b5d3141-f8b7-481e-9e97-9407d8f224b9'::uuid),
  ('d3b3ee07-53b7-48c2-9e93-36d49600190e'::uuid,'2026-12-23'::date,'20:20:00'::time,1,9,4,'435af587-f6ea-5030-a097-94ad466481c2'::uuid,'3a2cbf2d-326d-4a3b-bd94-56ac4f46a999'::uuid),
  ('a5649a38-42b2-40ec-93a4-32305b30911d'::uuid,'2026-12-23'::date,'20:20:00'::time,2,9,4,'8f0b3cd6-a819-411e-b08c-b57a3c9367fe'::uuid,'a7306808-977f-496c-8f6c-3141529ca76c'::uuid),
  ('0a26f246-5bf5-4a0f-b040-44f68e4658c6'::uuid,'2026-12-23'::date,'21:00:00'::time,1,9,2,'bafe147f-c3ac-4285-8159-f8e13a06e067'::uuid,'b4b3cb39-f59c-4ea3-b176-8e637bfb7e8b'::uuid),
  ('3aceda00-dda0-4670-87df-c5bbc2c62524'::uuid,'2027-01-20'::date,'19:00:00'::time,1,11,2,'5b5d3141-f8b7-481e-9e97-9407d8f224b9'::uuid,'a4eb0d33-ec37-42c2-bb83-b25ac1f046b5'::uuid),
  ('7771d783-b0f0-4175-87ab-6a4083720bf6'::uuid,'2027-01-20'::date,'19:00:00'::time,2,11,6,'8902231b-a7f3-474b-96da-c8b3ac09c74b'::uuid,'435af587-f6ea-5030-a097-94ad466481c2'::uuid),
  ('4e18f2a6-4653-4fec-951c-1f736e9bbc0a'::uuid,'2027-01-20'::date,'19:40:00'::time,1,11,4,'b3be09fa-1f9e-4501-be80-ae0346804d31'::uuid,'bf6a7c6e-83e0-4d6d-8354-9a89ab679eb3'::uuid),
  ('715a65ff-3a41-4946-a7b0-af3b8e7e6903'::uuid,'2027-01-20'::date,'19:40:00'::time,2,11,4,'92b8f805-41b1-446a-b843-6f7cc7083e90'::uuid,'3a2cbf2d-326d-4a3b-bd94-56ac4f46a999'::uuid),
  ('92aa98b6-0178-4576-a492-4d2e52839d1a'::uuid,'2027-01-20'::date,'20:20:00'::time,1,11,8,'8f0b3cd6-a819-411e-b08c-b57a3c9367fe'::uuid,'b7102a75-a3ad-488c-b16e-f6da36e7f7ba'::uuid),
  ('4e48da53-324d-438d-871f-4b94de49a29e'::uuid,'2027-01-20'::date,'20:20:00'::time,2,11,6,'2c8b11cb-0809-475a-a9e8-d39834c41ccb'::uuid,'b4b3cb39-f59c-4ea3-b176-8e637bfb7e8b'::uuid),
  ('379b94c6-f569-4f06-b73a-a0d8886e6d02'::uuid,'2027-01-20'::date,'21:00:00'::time,1,11,5,'a7306808-977f-496c-8f6c-3141529ca76c'::uuid,'bafe147f-c3ac-4285-8159-f8e13a06e067'::uuid),
  ('5eb2c56e-066d-4db5-ad3f-908b5fb3ef8d'::uuid,'2027-02-24'::date,'19:00:00'::time,1,16,2,'5b5d3141-f8b7-481e-9e97-9407d8f224b9'::uuid,'92b8f805-41b1-446a-b843-6f7cc7083e90'::uuid),
  ('5be781a6-1b02-4020-811e-01e2de1b7258'::uuid,'2027-02-24'::date,'19:00:00'::time,2,16,6,'b7102a75-a3ad-488c-b16e-f6da36e7f7ba'::uuid,'3a2cbf2d-326d-4a3b-bd94-56ac4f46a999'::uuid),
  ('2fb033a3-9ed7-461a-b320-91b8d5342885'::uuid,'2027-02-24'::date,'19:40:00'::time,1,16,6,'bf6a7c6e-83e0-4d6d-8354-9a89ab679eb3'::uuid,'8902231b-a7f3-474b-96da-c8b3ac09c74b'::uuid),
  ('ef242b1e-2066-4149-a41e-25187153ef0a'::uuid,'2027-02-24'::date,'19:40:00'::time,2,16,6,'2c8b11cb-0809-475a-a9e8-d39834c41ccb'::uuid,'435af587-f6ea-5030-a097-94ad466481c2'::uuid),
  ('75f32212-26ea-496c-94e9-ec5d928557c8'::uuid,'2027-02-24'::date,'20:20:00'::time,1,16,4,'b3be09fa-1f9e-4501-be80-ae0346804d31'::uuid,'a7306808-977f-496c-8f6c-3141529ca76c'::uuid),
  ('83556924-bab6-404d-82ed-2ded330416db'::uuid,'2027-02-24'::date,'20:20:00'::time,2,16,4,'a4eb0d33-ec37-42c2-bb83-b25ac1f046b5'::uuid,'b4b3cb39-f59c-4ea3-b176-8e637bfb7e8b'::uuid),
  ('91ea2709-71d1-45f3-b2ff-edfaa120000b'::uuid,'2027-02-24'::date,'21:00:00'::time,1,16,10,'8f0b3cd6-a819-411e-b08c-b57a3c9367fe'::uuid,'bafe147f-c3ac-4285-8159-f8e13a06e067'::uuid),
  ('6522f004-1aa9-4721-b291-8ca8352d2fca'::uuid,'2027-03-24'::date,'19:00:00'::time,1,20,2,'a4eb0d33-ec37-42c2-bb83-b25ac1f046b5'::uuid,'bf6a7c6e-83e0-4d6d-8354-9a89ab679eb3'::uuid),
  ('cea2308a-6505-4c9c-a703-98270d76366b'::uuid,'2027-03-24'::date,'19:00:00'::time,2,20,6,'5b5d3141-f8b7-481e-9e97-9407d8f224b9'::uuid,'435af587-f6ea-5030-a097-94ad466481c2'::uuid),
  ('dcc763db-9ae3-41c7-9530-18d4f58eb164'::uuid,'2027-03-24'::date,'19:40:00'::time,1,20,4,'2c8b11cb-0809-475a-a9e8-d39834c41ccb'::uuid,'b3be09fa-1f9e-4501-be80-ae0346804d31'::uuid),
  ('8754ac79-942a-40b7-8a50-2936d75fa1f6'::uuid,'2027-03-24'::date,'19:40:00'::time,2,20,2,'b4b3cb39-f59c-4ea3-b176-8e637bfb7e8b'::uuid,'8902231b-a7f3-474b-96da-c8b3ac09c74b'::uuid),
  ('83c62d79-0788-4847-8f4a-31b4a2aaeb11'::uuid,'2027-03-24'::date,'20:20:00'::time,1,20,2,'8f0b3cd6-a819-411e-b08c-b57a3c9367fe'::uuid,'92b8f805-41b1-446a-b843-6f7cc7083e90'::uuid),
  ('26fcb64a-5e6f-4efb-955e-6e7b52439c37'::uuid,'2027-03-24'::date,'20:20:00'::time,2,20,4,'a7306808-977f-496c-8f6c-3141529ca76c'::uuid,'3a2cbf2d-326d-4a3b-bd94-56ac4f46a999'::uuid),
  ('c95cd12d-05f3-41ba-af72-e67a15c5425c'::uuid,'2027-03-24'::date,'21:00:00'::time,1,20,2,'bafe147f-c3ac-4285-8159-f8e13a06e067'::uuid,'b7102a75-a3ad-488c-b16e-f6da36e7f7ba'::uuid),
  ('4a835fad-cde8-4410-bdc2-9d1739aaa663'::uuid,'2027-03-31'::date,'19:00:00'::time,1,21,4,'3a2cbf2d-326d-4a3b-bd94-56ac4f46a999'::uuid,'bf6a7c6e-83e0-4d6d-8354-9a89ab679eb3'::uuid),
  ('9e326672-2063-48f0-bd49-f530fa863643'::uuid,'2027-03-31'::date,'19:00:00'::time,2,21,4,'8902231b-a7f3-474b-96da-c8b3ac09c74b'::uuid,'b3be09fa-1f9e-4501-be80-ae0346804d31'::uuid),
  ('28b14d84-4352-43ec-9cf3-e0947e58b77d'::uuid,'2027-03-31'::date,'19:40:00'::time,1,21,4,'92b8f805-41b1-446a-b843-6f7cc7083e90'::uuid,'435af587-f6ea-5030-a097-94ad466481c2'::uuid),
  ('3c6642f9-4809-405c-9fa7-923740628ea2'::uuid,'2027-03-31'::date,'19:40:00'::time,2,21,8,'b7102a75-a3ad-488c-b16e-f6da36e7f7ba'::uuid,'2c8b11cb-0809-475a-a9e8-d39834c41ccb'::uuid),
  ('9fd14609-c5a0-4d7d-8d8f-a34de3e9aa3d'::uuid,'2027-03-31'::date,'20:20:00'::time,1,21,2,'5b5d3141-f8b7-481e-9e97-9407d8f224b9'::uuid,'a7306808-977f-496c-8f6c-3141529ca76c'::uuid),
  ('e7ac44a7-44e7-4fa6-9475-4b395adbf43f'::uuid,'2027-03-31'::date,'20:20:00'::time,2,21,8,'8f0b3cd6-a819-411e-b08c-b57a3c9367fe'::uuid,'a4eb0d33-ec37-42c2-bb83-b25ac1f046b5'::uuid),
  ('55005c3f-2173-4e3f-814f-abc88f2f6f68'::uuid,'2027-03-31'::date,'21:00:00'::time,1,21,7,'b4b3cb39-f59c-4ea3-b176-8e637bfb7e8b'::uuid,'bafe147f-c3ac-4285-8159-f8e13a06e067'::uuid)
) AS b(id,match_date,kickoff_time,court,round_number,schedule_version,home_team_id,away_team_id);

CREATE TEMP TABLE dec23_targets ON COMMIT DROP AS SELECT * FROM (VALUES
  ('d5d695c3-d26a-4b72-8638-1a2dd36ca8a2'::uuid,'19:00:00'::time,1,'92b8f805-41b1-446a-b843-6f7cc7083e90'::uuid,'b3be09fa-1f9e-4501-be80-ae0346804d31'::uuid),
  ('da1437ac-a241-482c-97c9-3a17613f7204'::uuid,'19:40:00'::time,1,'3a2cbf2d-326d-4a3b-bd94-56ac4f46a999'::uuid,'bf6a7c6e-83e0-4d6d-8354-9a89ab679eb3'::uuid),
  ('83b3127c-431d-4f83-bdce-65a3a36ff467'::uuid,'19:40:00'::time,2,'5b5d3141-f8b7-481e-9e97-9407d8f224b9'::uuid,'435af587-f6ea-5030-a097-94ad466481c2'::uuid),
  ('d3b3ee07-53b7-48c2-9e93-36d49600190e'::uuid,'20:20:00'::time,1,'a7306808-977f-496c-8f6c-3141529ca76c'::uuid,'bafe147f-c3ac-4285-8159-f8e13a06e067'::uuid),
  ('a5649a38-42b2-40ec-93a4-32305b30911d'::uuid,'20:20:00'::time,2,'8f0b3cd6-a819-411e-b08c-b57a3c9367fe'::uuid,'b7102a75-a3ad-488c-b16e-f6da36e7f7ba'::uuid),
  ('0a26f246-5bf5-4a0f-b040-44f68e4658c6'::uuid,'21:00:00'::time,1,'a4eb0d33-ec37-42c2-bb83-b25ac1f046b5'::uuid,'b4b3cb39-f59c-4ea3-b176-8e637bfb7e8b'::uuid),
  ('92aa98b6-0178-4576-a492-4d2e52839d1a'::uuid,'20:20:00'::time,1,'8f0b3cd6-a819-411e-b08c-b57a3c9367fe'::uuid,'a7306808-977f-496c-8f6c-3141529ca76c'::uuid),
  ('379b94c6-f569-4f06-b73a-a0d8886e6d02'::uuid,'21:00:00'::time,1,'bafe147f-c3ac-4285-8159-f8e13a06e067'::uuid,'b7102a75-a3ad-488c-b16e-f6da36e7f7ba'::uuid),
  ('83556924-bab6-404d-82ed-2ded330416db'::uuid,'20:20:00'::time,2,'8f0b3cd6-a819-411e-b08c-b57a3c9367fe'::uuid,'a4eb0d33-ec37-42c2-bb83-b25ac1f046b5'::uuid),
  ('91ea2709-71d1-45f3-b2ff-edfaa120000b'::uuid,'21:00:00'::time,1,'bafe147f-c3ac-4285-8159-f8e13a06e067'::uuid,'b4b3cb39-f59c-4ea3-b176-8e637bfb7e8b'::uuid),
  ('6522f004-1aa9-4721-b291-8ca8352d2fca'::uuid,'19:00:00'::time,1,'b7102a75-a3ad-488c-b16e-f6da36e7f7ba'::uuid,'bf6a7c6e-83e0-4d6d-8354-9a89ab679eb3'::uuid),
  ('cea2308a-6505-4c9c-a703-98270d76366b'::uuid,'19:00:00'::time,2,'92b8f805-41b1-446a-b843-6f7cc7083e90'::uuid,'435af587-f6ea-5030-a097-94ad466481c2'::uuid),
  ('83c62d79-0788-4847-8f4a-31b4a2aaeb11'::uuid,'20:20:00'::time,1,'a4eb0d33-ec37-42c2-bb83-b25ac1f046b5'::uuid,'5b5d3141-f8b7-481e-9e97-9407d8f224b9'::uuid),
  ('c95cd12d-05f3-41ba-af72-e67a15c5425c'::uuid,'21:00:00'::time,1,'8f0b3cd6-a819-411e-b08c-b57a3c9367fe'::uuid,'bafe147f-c3ac-4285-8159-f8e13a06e067'::uuid),
  ('4a835fad-cde8-4410-bdc2-9d1739aaa663'::uuid,'19:00:00'::time,1,'a4eb0d33-ec37-42c2-bb83-b25ac1f046b5'::uuid,'bf6a7c6e-83e0-4d6d-8354-9a89ab679eb3'::uuid),
  ('28b14d84-4352-43ec-9cf3-e0947e58b77d'::uuid,'19:40:00'::time,1,'435af587-f6ea-5030-a097-94ad466481c2'::uuid,'3a2cbf2d-326d-4a3b-bd94-56ac4f46a999'::uuid),
  ('e7ac44a7-44e7-4fa6-9475-4b395adbf43f'::uuid,'20:20:00'::time,2,'8f0b3cd6-a819-411e-b08c-b57a3c9367fe'::uuid,'92b8f805-41b1-446a-b843-6f7cc7083e90'::uuid)
) AS t(id,kickoff_time,court,home_team_id,away_team_id);

CREATE TEMP TABLE dec23_awards ON COMMIT DROP AS SELECT * FROM (VALUES
  ('a5649a38-42b2-40ec-93a4-32305b30911d'::uuid,5,0),
  ('0a26f246-5bf5-4a0f-b040-44f68e4658c6'::uuid,5,0)
) AS a(id,home_score,away_score);

DO $$
DECLARE
  edition constant uuid := 'be008d39-f175-45c1-a232-2148d84b1cf9';
  changed integer;
BEGIN
  IF (SELECT count(*) FROM public.fixtures f
      WHERE f.competition_season_id=edition AND f.match_date IN ('2026-12-23','2027-01-20','2027-02-24','2027-03-24','2027-03-31')
      AND f.stage='regular_season' AND f.publication_state='published' AND f.schedule_status='scheduled') <> 35
     OR EXISTS (SELECT 1 FROM dec23_baseline b LEFT JOIN public.fixtures f USING(id)
       WHERE ROW(f.competition_season_id,f.match_date,f.kickoff_time,f.court,f.round_number,
         f.schedule_version,f.home_team_id,f.away_team_id,f.stage,f.publication_state,f.schedule_status)
       IS DISTINCT FROM ROW(edition,b.match_date,b.kickoff_time,b.court,b.round_number,
         b.schedule_version,b.home_team_id,b.away_team_id,'regular_season'::text,'published'::text,'scheduled'::text)) THEN
    RAISE EXCEPTION 'Published schedule baseline changed or transaction already applied';
  END IF;
  IF EXISTS (SELECT 1 FROM public.result_versions r JOIN dec23_targets t ON t.id=r.fixture_id)
     OR EXISTS (SELECT 1 FROM public.fixture_change_sets WHERE competition_season_id=edition AND status IN ('draft','pending_review')) THEN
    RAISE EXCEPTION 'Existing result work or pending fixture review requires inspection';
  END IF;

  UPDATE public.fixtures f SET publication_state='draft' FROM dec23_targets t WHERE f.id=t.id;
  UPDATE public.fixtures f SET home_team_id=t.home_team_id,away_team_id=t.away_team_id,
    kickoff_time=t.kickoff_time,court=t.court,publication_state='published'
    FROM dec23_targets t WHERE f.id=t.id;
  GET DIAGNOSTICS changed=ROW_COUNT;
  IF changed<>17 THEN RAISE EXCEPTION 'Unexpected fixture update count'; END IF;

  INSERT INTO public.result_versions(fixture_id,revision,status,home_score,away_score)
  SELECT id,1,'published',home_score,away_score FROM dec23_awards;
  GET DIAGNOSTICS changed=ROW_COUNT;
  IF changed<>2 THEN RAISE EXCEPTION 'Expected exactly two awarded results'; END IF;
END $$;

COMMIT;
