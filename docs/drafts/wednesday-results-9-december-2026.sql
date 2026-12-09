-- APPLIED RECEIPT: 9 December results, awarded draw and five fixture repairs. DO NOT RERUN.
BEGIN;
SET LOCAL lock_timeout='5s';
LOCK TABLE public.fixtures, public.result_versions, public.fixture_change_sets IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE result_plan ON COMMIT DROP AS SELECT * FROM (VALUES
('ae42eb61-f8f5-4d11-beab-f2fe7654ef2a'::uuid,10,'b4b3cb39-f59c-4ea3-b176-8e637bfb7e8b'::uuid,'b3be09fa-1f9e-4501-be80-ae0346804d31'::uuid,'b4b3cb39-f59c-4ea3-b176-8e637bfb7e8b'::uuid,'bf6a7c6e-83e0-4d6d-8354-9a89ab679eb3'::uuid,5,5,true),
('11bda6d9-7fa1-476b-b1ac-34bd784772bc'::uuid,4,'5b5d3141-f8b7-481e-9e97-9407d8f224b9'::uuid,'8f0b3cd6-a819-411e-b08c-b57a3c9367fe'::uuid,'5b5d3141-f8b7-481e-9e97-9407d8f224b9'::uuid,'8f0b3cd6-a819-411e-b08c-b57a3c9367fe'::uuid,12,3,false),
('85870fd5-0daf-436d-842c-1393a879891d'::uuid,7,'2c8b11cb-0809-475a-a9e8-d39834c41ccb'::uuid,'b7102a75-a3ad-488c-b16e-f6da36e7f7ba'::uuid,'2c8b11cb-0809-475a-a9e8-d39834c41ccb'::uuid,'b7102a75-a3ad-488c-b16e-f6da36e7f7ba'::uuid,6,12,false),
('68dfe148-4796-437e-8508-468a3cbc6b8d'::uuid,8,'bf6a7c6e-83e0-4d6d-8354-9a89ab679eb3'::uuid,'435af587-f6ea-5030-a097-94ad466481c2'::uuid,'8902231b-a7f3-474b-96da-c8b3ac09c74b'::uuid,'435af587-f6ea-5030-a097-94ad466481c2'::uuid,7,2,false),
('0c6008ac-ac84-421b-9ae6-7a7e42ae77c9'::uuid,10,'8902231b-a7f3-474b-96da-c8b3ac09c74b'::uuid,'a4eb0d33-ec37-42c2-bb83-b25ac1f046b5'::uuid,'b3be09fa-1f9e-4501-be80-ae0346804d31'::uuid,'a4eb0d33-ec37-42c2-bb83-b25ac1f046b5'::uuid,9,3,false),
('12a69a08-2c11-4f44-be04-0a23c4ba96b4'::uuid,4,'bafe147f-c3ac-4285-8159-f8e13a06e067'::uuid,'a7306808-977f-496c-8f6c-3141529ca76c'::uuid,'bafe147f-c3ac-4285-8159-f8e13a06e067'::uuid,'a7306808-977f-496c-8f6c-3141529ca76c'::uuid,13,7,false),
('88dbdb61-2607-4c31-b560-0155b3f3bcc8'::uuid,10,'3a2cbf2d-326d-4a3b-bd94-56ac4f46a999'::uuid,'92b8f805-41b1-446a-b843-6f7cc7083e90'::uuid,'3a2cbf2d-326d-4a3b-bd94-56ac4f46a999'::uuid,'92b8f805-41b1-446a-b843-6f7cc7083e90'::uuid,5,7,false),
('608bd35f-7bde-44dc-af2a-a07dc68167a5'::uuid,5,'b3be09fa-1f9e-4501-be80-ae0346804d31'::uuid,'a4eb0d33-ec37-42c2-bb83-b25ac1f046b5'::uuid,'a4eb0d33-ec37-42c2-bb83-b25ac1f046b5'::uuid,'8902231b-a7f3-474b-96da-c8b3ac09c74b'::uuid,NULL,NULL,false),
('c5d27254-8051-42ac-8339-2ccf8206f9d6'::uuid,6,'8902231b-a7f3-474b-96da-c8b3ac09c74b'::uuid,'b4b3cb39-f59c-4ea3-b176-8e637bfb7e8b'::uuid,'b4b3cb39-f59c-4ea3-b176-8e637bfb7e8b'::uuid,'b3be09fa-1f9e-4501-be80-ae0346804d31'::uuid,NULL,NULL,false),
('1fc859bb-e6c9-4812-a16b-7b3fdbe2429f'::uuid,6,'b7102a75-a3ad-488c-b16e-f6da36e7f7ba'::uuid,'a7306808-977f-496c-8f6c-3141529ca76c'::uuid,'bf6a7c6e-83e0-4d6d-8354-9a89ab679eb3'::uuid,'435af587-f6ea-5030-a097-94ad466481c2'::uuid,NULL,NULL,false),
('bf6bc0ee-38d8-4dc6-9cd9-723a7782fc9c'::uuid,4,'435af587-f6ea-5030-a097-94ad466481c2'::uuid,'8902231b-a7f3-474b-96da-c8b3ac09c74b'::uuid,'b7102a75-a3ad-488c-b16e-f6da36e7f7ba'::uuid,'a7306808-977f-496c-8f6c-3141529ca76c'::uuid,NULL,NULL,false),
('e0344891-dd70-4444-a172-7a2fc23342b2'::uuid,8,'b4b3cb39-f59c-4ea3-b176-8e637bfb7e8b'::uuid,'bf6a7c6e-83e0-4d6d-8354-9a89ab679eb3'::uuid,'8902231b-a7f3-474b-96da-c8b3ac09c74b'::uuid,'b4b3cb39-f59c-4ea3-b176-8e637bfb7e8b'::uuid,NULL,NULL,false)
) AS p(id,version,old_home,old_away,new_home,new_away,home_score,away_score,awarded);
DO $$ BEGIN
 IF (SELECT count(*) FROM result_plan p JOIN public.fixtures f USING (id)
 WHERE (f.schedule_version,f.home_team_id,f.away_team_id)=(p.version,p.old_home,p.old_away)
 AND f.publication_state=(CASE WHEN p.awarded THEN 'draft' ELSE 'published' END)
 AND f.schedule_status=(CASE WHEN p.awarded THEN 'cancelled' ELSE 'scheduled' END))<>12
 OR EXISTS (SELECT 1 FROM public.result_versions r JOIN result_plan p ON r.fixture_id=p.id)
 OR EXISTS (SELECT 1 FROM public.fixture_change_sets WHERE competition_season_id='be008d39-f175-45c1-a232-2148d84b1cf9' AND status IN ('draft','pending_review'))
 THEN RAISE EXCEPTION 'Fixture baseline changed or conflicting work exists'; END IF;
END $$;
UPDATE public.fixtures f
SET home_team_id=p.new_home,away_team_id=p.new_away,publication_state='published',
    schedule_status='scheduled',public_note=CASE WHEN p.awarded THEN 'Awarded draw to Buckle City, filling Dream Team''s slot. No match played.' ELSE f.public_note END
FROM result_plan p
WHERE f.id=p.id AND (p.awarded OR (p.old_home,p.old_away)<>(p.new_home,p.new_away));
INSERT INTO public.result_versions(fixture_id,revision,status,home_score,away_score)
SELECT id,1,'published',home_score,away_score FROM result_plan WHERE home_score IS NOT NULL;
COMMIT;
