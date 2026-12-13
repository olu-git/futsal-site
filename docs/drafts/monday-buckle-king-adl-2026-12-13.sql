-- APPLIED RECEIPT: 13 December 2026. Do not rerun.
-- Monday Division A, 2026 - Season 2. All 26 references verified in production.
-- Retain five earlier Buckle results and credit opponents as recorded.
-- Apply a published adjustment to offset those matches on Buckle's ladder row only.
BEGIN;
SET LOCAL lock_timeout = '5s';
SET LOCAL statement_timeout = '30s';
LOCK TABLE public.teams, public.fixtures, public.result_versions, public.standing_adjustments,
  public.fixture_change_sets IN SHARE ROW EXCLUSIVE MODE;

CREATE TEMP TABLE replacement_teams ON COMMIT DROP AS SELECT * FROM (VALUES
  ('57b0b3f9-24a5-4ea7-9e1b-fd3faa90891c'::uuid, 'King ADL'::text, 'active'::text, 'true'::boolean, '2'::bigint, '2026-10-13T01:55:32.481516+00:00'::timestamptz),
  ('997291fd-33ff-40cc-9fd8-be732f6e07ca'::uuid, 'Buckle City'::text, 'withdrawn'::text, 'false'::boolean, '6'::bigint, '2026-11-16T13:34:19.698625+00:00'::timestamptz)
) AS t(id,name,status,standings_eligible,profile_version,updated_at);

CREATE TEMP TABLE replacement_fixtures ON COMMIT DROP AS SELECT * FROM (VALUES
  ('73ffc9e4-7a7d-4aee-b7a5-dc126358fc3d'::uuid, '2026-10-12'::date, '20:20:00'::time, '1'::int, '2'::int, '8c867565-d3f7-4445-b799-a2b0e15b510d'::uuid, '57b0b3f9-24a5-4ea7-9e1b-fd3faa90891c'::uuid, '1'::bigint),
  ('f21d315e-e106-4dd5-b47f-c676469407a2'::uuid, '2026-10-12'::date, '20:20:00'::time, '1'::int, '1'::int, '997291fd-33ff-40cc-9fd8-be732f6e07ca'::uuid, 'ec502bdd-d24e-48cf-84fb-f27f11387fda'::uuid, '2'::bigint),
  ('3f44938e-938e-4160-a978-6446b4d86151'::uuid, '2026-10-19'::date, '21:00:00'::time, '2'::int, '1'::int, '997291fd-33ff-40cc-9fd8-be732f6e07ca'::uuid, '8464062e-5897-4573-a075-d283236dd36c'::uuid, '4'::bigint),
  ('d643c4f5-4a21-56b7-a825-09b6cb13e564'::uuid, '2026-10-19'::date, '21:00:00'::time, '2'::int, '2'::int, '3a9c1f75-ecbe-4c05-85b9-bacfd65fb7ff'::uuid, '57b0b3f9-24a5-4ea7-9e1b-fd3faa90891c'::uuid, '3'::bigint),
  ('c3be4e8e-7fd3-4f84-a418-eb3b777fdc19'::uuid, '2026-10-26'::date, '19:40:00'::time, '3'::int, '1'::int, '57b0b3f9-24a5-4ea7-9e1b-fd3faa90891c'::uuid, '3a9c1f75-ecbe-4c05-85b9-bacfd65fb7ff'::uuid, '3'::bigint),
  ('9e64b669-fbea-4555-b515-790514443ea0'::uuid, '2026-10-26'::date, '21:00:00'::time, '3'::int, '2'::int, '0ad2ddbd-80e1-40f5-bb80-2e756a3d9419'::uuid, '997291fd-33ff-40cc-9fd8-be732f6e07ca'::uuid, '1'::bigint),
  ('a6d024dc-c03a-4f2f-8c5f-db8d35dd801d'::uuid, '2026-11-09'::date, '19:40:00'::time, '4'::int, '1'::int, 'bd834936-1b8a-4dd7-9013-d4b792862b67'::uuid, '997291fd-33ff-40cc-9fd8-be732f6e07ca'::uuid, '8'::bigint),
  ('5a0e2b47-3351-58e6-a9fe-b69200a94fb5'::uuid, '2026-11-09'::date, '21:00:00'::time, '4'::int, '1'::int, '8464062e-5897-4573-a075-d283236dd36c'::uuid, '57b0b3f9-24a5-4ea7-9e1b-fd3faa90891c'::uuid, '7'::bigint),
  ('0638c88d-ff1e-419c-88d6-a9efebdead2d'::uuid, '2026-11-16'::date, '19:00:00'::time, '5'::int, '1'::int, 'ec502bdd-d24e-48cf-84fb-f27f11387fda'::uuid, '997291fd-33ff-40cc-9fd8-be732f6e07ca'::uuid, '9'::bigint),
  ('6368bf78-92b6-4222-8ad2-1bdcddadbc45'::uuid, '2026-11-16'::date, '21:00:00'::time, '5'::int, '2'::int, '0ad2ddbd-80e1-40f5-bb80-2e756a3d9419'::uuid, '57b0b3f9-24a5-4ea7-9e1b-fd3faa90891c'::uuid, '2'::bigint),
  ('2716bf44-3cfa-4852-9a6c-0b02c7024703'::uuid, '2026-11-23'::date, '20:20:00'::time, '6'::int, '1'::int, '544ff92b-0753-4e4f-9feb-bdcdf9c74a98'::uuid, '57b0b3f9-24a5-4ea7-9e1b-fd3faa90891c'::uuid, '6'::bigint),
  ('91fcbb8f-9d3c-4635-87e6-f14b88c61834'::uuid, '2026-11-30'::date, '20:20:00'::time, '7'::int, '1'::int, '57b0b3f9-24a5-4ea7-9e1b-fd3faa90891c'::uuid, 'ec502bdd-d24e-48cf-84fb-f27f11387fda'::uuid, '11'::bigint),
  ('796b3a31-a52a-4626-8be4-36deb3c629dd'::uuid, '2026-12-07'::date, '19:40:00'::time, '8'::int, '2'::int, '57b0b3f9-24a5-4ea7-9e1b-fd3faa90891c'::uuid, 'e5b8d7c3-89e1-430a-94b4-afd7b42cbe43'::uuid, '9'::bigint),
  ('ccb8339b-3c18-5aee-9a8e-48cf19904356'::uuid, '2026-12-14'::date, '19:40:00'::time, '9'::int, '2'::int, 'b78bd03e-1e87-4cf7-8a0e-409f5de92959'::uuid, '57b0b3f9-24a5-4ea7-9e1b-fd3faa90891c'::uuid, '7'::bigint),
  ('b06c491f-554e-4a86-b777-c17701484281'::uuid, '2026-12-21'::date, '20:20:00'::time, '10'::int, '1'::int, '57b0b3f9-24a5-4ea7-9e1b-fd3faa90891c'::uuid, '8c867565-d3f7-4445-b799-a2b0e15b510d'::uuid, '4'::bigint),
  ('5e914657-5452-4495-8633-a9122d932a8d'::uuid, '2027-01-11'::date, '21:00:00'::time, '11'::int, '1'::int, '57b0b3f9-24a5-4ea7-9e1b-fd3faa90891c'::uuid, '44d7e359-957a-4b38-8a0a-40b698d609c9'::uuid, '2'::bigint),
  ('ffae2a06-3f8b-4d00-ace6-74de400d39bc'::uuid, '2027-01-18'::date, '20:20:00'::time, '12'::int, '2'::int, '8434b3b9-091d-4d8b-ab29-f857807d1c3b'::uuid, '57b0b3f9-24a5-4ea7-9e1b-fd3faa90891c'::uuid, '8'::bigint),
  ('fb9c6644-f47f-4ed7-88cd-6e3ad8b7731f'::uuid, '2027-01-25'::date, '21:00:00'::time, '13'::int, '1'::int, '57b0b3f9-24a5-4ea7-9e1b-fd3faa90891c'::uuid, '38580a95-ab89-5ddd-a71d-c31ed05de4bd'::uuid, '6'::bigint),
  ('355a91d8-13ce-4424-bb4d-27448790a739'::uuid, '2027-02-01'::date, '19:40:00'::time, '14'::int, '2'::int, '57b0b3f9-24a5-4ea7-9e1b-fd3faa90891c'::uuid, 'b78bd03e-1e87-4cf7-8a0e-409f5de92959'::uuid, '11'::bigint),
  ('a8abdf76-e2e4-4951-beb1-94f190167ed0'::uuid, '2027-02-08'::date, '20:20:00'::time, '15'::int, '2'::int, 'd16662f1-9520-4f2a-b30b-ede1db30f28d'::uuid, '57b0b3f9-24a5-4ea7-9e1b-fd3faa90891c'::uuid, '4'::bigint),
  ('6c26d9d9-750c-459e-8d1b-01329231ede5'::uuid, '2027-02-15'::date, '19:40:00'::time, '16'::int, '2'::int, '57b0b3f9-24a5-4ea7-9e1b-fd3faa90891c'::uuid, '544ff92b-0753-4e4f-9feb-bdcdf9c74a98'::uuid, '7'::bigint),
  ('58553fcd-54be-4cf1-817c-308c5cc80ec1'::uuid, '2027-02-22'::date, '19:40:00'::time, '17'::int, '2'::int, '44d7e359-957a-4b38-8a0a-40b698d609c9'::uuid, '57b0b3f9-24a5-4ea7-9e1b-fd3faa90891c'::uuid, '11'::bigint),
  ('fbec2d26-3007-4521-aa4e-e461fd5b1832'::uuid, '2027-03-01'::date, '21:00:00'::time, '18'::int, '2'::int, 'e5b8d7c3-89e1-430a-94b4-afd7b42cbe43'::uuid, '57b0b3f9-24a5-4ea7-9e1b-fd3faa90891c'::uuid, '13'::bigint),
  ('6b1ce9a4-e319-4f38-b9f5-ff31772cdff8'::uuid, '2027-03-15'::date, '21:00:00'::time, '19'::int, '1'::int, '57b0b3f9-24a5-4ea7-9e1b-fd3faa90891c'::uuid, 'f0402dd7-5aa2-4a6b-98ee-6d8663c6a76c'::uuid, '7'::bigint),
  ('5b930c2a-eadc-4432-8aa8-654bf948b6b3'::uuid, '2027-03-22'::date, '20:20:00'::time, '20'::int, '2'::int, '57b0b3f9-24a5-4ea7-9e1b-fd3faa90891c'::uuid, '0ad2ddbd-80e1-40f5-bb80-2e756a3d9419'::uuid, '4'::bigint),
  ('8b0eee00-c925-4cd3-a3f3-58ed6b1e28ec'::uuid, '2027-04-05'::date, '20:20:00'::time, '21'::int, '1'::int, '57b0b3f9-24a5-4ea7-9e1b-fd3faa90891c'::uuid, '8434b3b9-091d-4d8b-ab29-f857807d1c3b'::uuid, '5'::bigint),
  ('8f564fcb-4424-49c5-bf6f-46e2d745f953'::uuid, '2027-04-12'::date, '21:00:00'::time, '22'::int, '2'::int, '57b0b3f9-24a5-4ea7-9e1b-fd3faa90891c'::uuid, '8464062e-5897-4573-a075-d283236dd36c'::uuid, '4'::bigint),
  ('faa95b17-a5ec-42de-a3df-bbc69907b623'::uuid, '2027-04-19'::date, '19:40:00'::time, '23'::int, '2'::int, 'f0402dd7-5aa2-4a6b-98ee-6d8663c6a76c'::uuid, '57b0b3f9-24a5-4ea7-9e1b-fd3faa90891c'::uuid, '6'::bigint),
  ('fd64b9bc-2c80-44b8-a10f-70cbff5be808'::uuid, '2027-04-26'::date, '20:20:00'::time, '24'::int, '2'::int, 'ec502bdd-d24e-48cf-84fb-f27f11387fda'::uuid, '57b0b3f9-24a5-4ea7-9e1b-fd3faa90891c'::uuid, '4'::bigint),
  ('82bcdc2e-75dc-4450-ad10-42a5efc0be0f'::uuid, '2027-05-03'::date, '21:00:00'::time, '25'::int, '2'::int, '57b0b3f9-24a5-4ea7-9e1b-fd3faa90891c'::uuid, 'd16662f1-9520-4f2a-b30b-ede1db30f28d'::uuid, '6'::bigint),
  ('5b9c8bdf-33e5-43db-8f8a-e500ddaf94f5'::uuid, '2027-05-10'::date, '19:40:00'::time, '26'::int, '2'::int, '38580a95-ab89-5ddd-a71d-c31ed05de4bd'::uuid, '57b0b3f9-24a5-4ea7-9e1b-fd3faa90891c'::uuid, '9'::bigint)
) AS f(id,match_date,kickoff_time,round_number,court,home_team_id,away_team_id,schedule_version);

CREATE TEMP TABLE replacement_results ON COMMIT DROP AS SELECT * FROM (VALUES
  ('29c81231-402c-450f-a70f-ed143bac0f7e'::uuid, '6368bf78-92b6-4222-8ad2-1bdcddadbc45'::uuid, 'published'::text, '1'::int, '7'::int, '3'::int, NULL::text),
  ('3090a8d5-08e0-4836-a498-a86a5e2c5317'::uuid, '9e64b669-fbea-4555-b515-790514443ea0'::uuid, 'published'::text, '1'::int, '3'::int, '10'::int, NULL::text),
  ('4ad67c76-a542-46e0-9ca2-453f3e300bee'::uuid, '91fcbb8f-9d3c-4635-87e6-f14b88c61834'::uuid, 'published'::text, '1'::int, '2'::int, '6'::int, NULL::text),
  ('518cc3c0-7117-461a-9a2d-520828a3e3f4'::uuid, 'c3be4e8e-7fd3-4f84-a418-eb3b777fdc19'::uuid, 'published'::text, '1'::int, '5'::int, '6'::int, NULL::text),
  ('6a1a6363-c278-4b14-a7fd-a659c3ce5611'::uuid, '0638c88d-ff1e-419c-88d6-a9efebdead2d'::uuid, 'published'::text, '1'::int, '3'::int, '7'::int, NULL::text),
  ('6c064f93-6939-4126-8eba-131e0170e066'::uuid, '5a0e2b47-3351-58e6-a9fe-b69200a94fb5'::uuid, 'published'::text, '1'::int, '8'::int, '3'::int, NULL::text),
  ('980ae89b-afb2-4b0e-9363-b2f814397033'::uuid, '796b3a31-a52a-4626-8be4-36deb3c629dd'::uuid, 'published'::text, '1'::int, '1'::int, '11'::int, NULL::text),
  ('9e88bd5c-bafb-4928-bea7-3abed273e182'::uuid, 'd643c4f5-4a21-56b7-a825-09b6cb13e564'::uuid, 'published'::text, '1'::int, '5'::int, '4'::int, NULL::text),
  ('a4e8f05a-9502-4324-8e84-a23b2096cbd2'::uuid, '3f44938e-938e-4160-a978-6446b4d86151'::uuid, 'published'::text, '1'::int, '4'::int, '12'::int, NULL::text),
  ('c6e91653-c411-4d4c-bce3-550a421c3be1'::uuid, 'a6d024dc-c03a-4f2f-8c5f-db8d35dd801d'::uuid, 'published'::text, '1'::int, '5'::int, '0'::int, NULL::text),
  ('e896b677-ac85-4425-86e4-e41049833207'::uuid, 'f21d315e-e106-4dd5-b47f-c676469407a2'::uuid, 'published'::text, '1'::int, '7'::int, '7'::int, NULL::text),
  ('eb43a131-d966-4437-8a01-5caf99596237'::uuid, '73ffc9e4-7a7d-4aee-b7a5-dc126358fc3d'::uuid, 'published'::text, '1'::int, '12'::int, '5'::int, NULL::text),
  ('eca22356-b0f1-419a-b7de-c04981d75688'::uuid, '2716bf44-3cfa-4852-9a6c-0b02c7024703'::uuid, 'published'::text, '1'::int, '5'::int, '8'::int, NULL::text)
) AS r(id,fixture_id,status,revision,home_score,away_score,forfeit_side);

DO $$
DECLARE
  edition constant uuid := '62ce7ec9-459e-4acf-bec5-c6734a3199ef';
  outgoing constant uuid := '57b0b3f9-24a5-4ea7-9e1b-fd3faa90891c';
  incoming constant uuid := '997291fd-33ff-40cc-9fd8-be732f6e07ca';
  changed integer;
BEGIN
  IF EXISTS (SELECT 1 FROM replacement_teams b LEFT JOIN public.teams t USING(id)
      WHERE ROW(t.competition_season_id,t.name,t.status,t.standings_eligible,t.profile_version,t.updated_at)
      IS DISTINCT FROM ROW(edition,b.name,b.status,b.standings_eligible,b.profile_version,b.updated_at)) THEN
    RAISE EXCEPTION 'Monday team baselines changed';
  END IF;

  IF (SELECT count(*) FROM public.fixtures f
      WHERE f.competition_season_id=edition AND f.stage='regular_season'
        AND f.publication_state='published' AND f.schedule_status='scheduled'
        AND (f.home_team_id IN (outgoing,incoming) OR f.away_team_id IN (outgoing,incoming))) <> 31
     OR EXISTS (SELECT 1 FROM replacement_fixtures b LEFT JOIN public.fixtures f USING(id)
      WHERE ROW(f.competition_season_id,f.stage,f.publication_state,f.schedule_status,
        f.match_date,f.kickoff_time,f.round_number,f.court,f.home_team_id,f.away_team_id,f.schedule_version)
      IS DISTINCT FROM ROW(edition,'regular_season'::text,'published'::text,'scheduled'::text,
        b.match_date,b.kickoff_time,b.round_number,b.court,b.home_team_id,b.away_team_id,b.schedule_version)) THEN
    RAISE EXCEPTION 'Monday fixture baselines changed';
  END IF;

  IF (SELECT count(*) FROM public.result_versions r JOIN replacement_fixtures f ON f.id=r.fixture_id) <> 13
     OR EXISTS (SELECT 1 FROM replacement_results b LEFT JOIN public.result_versions r USING(id)
      WHERE ROW(r.fixture_id,r.status,r.revision,r.home_score,r.away_score,r.forfeit_side)
        IS DISTINCT FROM ROW(b.fixture_id,b.status,b.revision,b.home_score,b.away_score,b.forfeit_side)) THEN
    RAISE EXCEPTION 'Monday results baseline changed';
  END IF;

  IF EXISTS (SELECT 1 FROM public.standing_adjustments WHERE team_id IN (outgoing,incoming))
     OR EXISTS (SELECT 1 FROM public.fixture_change_sets WHERE competition_season_id=edition AND status IN ('draft','pending_review')) THEN
    RAISE EXCEPTION 'Existing adjustment or pending fixture review requires inspection';
  END IF;

  UPDATE public.teams
  SET status=CASE WHEN id=incoming THEN 'active' ELSE 'replaced' END,
      standings_eligible=(id=incoming), profile_version=profile_version+1
  WHERE id IN (incoming,outgoing);

  UPDATE public.fixtures f
  SET home_team_id=CASE WHEN f.home_team_id=outgoing THEN incoming ELSE f.home_team_id END,
      away_team_id=CASE WHEN f.away_team_id=outgoing THEN incoming ELSE f.away_team_id END
  FROM replacement_fixtures b
  WHERE f.id=b.id AND outgoing IN (b.home_team_id,b.away_team_id);
  GET DIAGNOSTICS changed=ROW_COUNT;
  IF changed <> 26 THEN RAISE EXCEPTION 'Expected 26 inherited fixtures'; END IF;

  INSERT INTO public.standing_adjustments (
    competition_season_id,team_id,legacy_id,played_delta,wins_delta,draws_delta,losses_delta,
    goals_for_delta,goals_against_delta,points_delta,reason,publication_state,published_at)
  VALUES (edition,incoming,'mon-buckle-city-first-stint-offset-2026-12-13',
    -5,-2,-1,-2,-28,-30,-7,
    'Buckle City inherited King ADL’s place and record. This offsets only Buckle City’s five earlier matches for its ladder total. Those matches and opponents’ standings credits remain recorded.',
    'published',now());
END $$;

COMMIT;
