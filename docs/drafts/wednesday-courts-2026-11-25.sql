-- APPLIED RECEIPT: 25 November court swaps; production transaction 1846. DO NOT RERUN.
-- 20:20: Buckle City-King ADL Court 1; MTS FC-Rinnai Court 2.
-- 21:00: Xaywan-Goldlink Up Court 1; AFG-Umoja Stars Court 2.
-- Applied with explicit organiser approval. Full anonymous readback verifies only four courts/version metadata changed; all results preserved.
BEGIN;
SET LOCAL lock_timeout='5s';
SET LOCAL statement_timeout='30s';
LOCK TABLE public.fixtures, public.result_versions, public.fixture_change_sets
  IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE court_fixtures_before ON COMMIT DROP AS SELECT * FROM public.fixtures;
CREATE TEMP TABLE court_results_before ON COMMIT DROP AS SELECT * FROM public.result_versions;
CREATE TEMP TABLE court_audit_before ON COMMIT DROP AS SELECT * FROM public.admin_audit_log;
DO $$
BEGIN
  IF (SELECT count(*) FROM public.fixtures
      WHERE competition_season_id='be008d39-f175-45c1-a232-2148d84b1cf9'
      AND match_date='2026-11-25' AND publication_state='published'
      AND schedule_status='scheduled') <> 8 THEN
    RAISE EXCEPTION 'Tonight schedule changed; inspect before retrying';
  END IF;
  IF (SELECT count(*) FROM public.fixtures f JOIN public.teams h ON h.id=f.home_team_id
      JOIN public.teams a ON a.id=f.away_team_id
      WHERE f.competition_season_id='be008d39-f175-45c1-a232-2148d84b1cf9'
      AND f.match_date='2026-11-25' AND f.kickoff_time IN ('20:20','21:00')
      AND f.stage='regular_season' AND f.publication_state='published' AND f.schedule_status='scheduled'
      AND ((f.id='27291b93-73d1-4d3e-9195-7753f46fded3' AND f.court=2
        AND f.kickoff_time='20:20' AND f.schedule_version=5 AND h.name='Buckle City' AND a.name='King ADL')
      OR (f.id='d85f40cb-4e60-459e-a171-d506e816c855' AND f.court=1
        AND f.kickoff_time='20:20' AND f.schedule_version=5 AND h.name='MTS FC' AND a.name='Rinnai')
      OR (f.id='dfeb5483-0ccc-47dc-8270-0c42aa51d172' AND f.court=1 AND f.kickoff_time='21:00' AND f.schedule_version=2 AND h.name='AFG' AND a.name='Umoja Stars')
      OR (f.id='ec77e117-f603-434b-b678-30313ab426ea' AND f.court=2 AND f.kickoff_time='21:00' AND f.schedule_version=8 AND h.name='Xaywan' AND a.name='Goldlink Up'))) <> 4 THEN
    RAISE EXCEPTION 'Court swap baseline changed or already applied';
  END IF;
  IF EXISTS (SELECT 1 FROM public.result_versions WHERE fixture_id IN
      ('27291b93-73d1-4d3e-9195-7753f46fded3','d85f40cb-4e60-459e-a171-d506e816c855','dfeb5483-0ccc-47dc-8270-0c42aa51d172','ec77e117-f603-434b-b678-30313ab426ea')) THEN
    RAISE EXCEPTION 'Result work exists; inspect before changing a played assignment';
  END IF;
  IF EXISTS (SELECT 1 FROM public.fixture_change_sets
      WHERE competition_season_id='be008d39-f175-45c1-a232-2148d84b1cf9'
      AND status IN ('draft','pending_review')) THEN
    RAISE EXCEPTION 'Pending fixture changes require review first';
  END IF;
END $$;
-- Temporarily free both immediate unique court slots inside this transaction.
UPDATE public.fixtures SET publication_state='draft', court=3-court
WHERE id IN ('27291b93-73d1-4d3e-9195-7753f46fded3','d85f40cb-4e60-459e-a171-d506e816c855','dfeb5483-0ccc-47dc-8270-0c42aa51d172','ec77e117-f603-434b-b678-30313ab426ea');
UPDATE public.fixtures SET publication_state='published'
WHERE id IN ('27291b93-73d1-4d3e-9195-7753f46fded3','d85f40cb-4e60-459e-a171-d506e816c855','dfeb5483-0ccc-47dc-8270-0c42aa51d172','ec77e117-f603-434b-b678-30313ab426ea');
DO $$
BEGIN
  IF EXISTS (SELECT 1 FROM court_fixtures_before b FULL JOIN public.fixtures f USING(id)
      WHERE CASE WHEN b.id IN ('27291b93-73d1-4d3e-9195-7753f46fded3','d85f40cb-4e60-459e-a171-d506e816c855','dfeb5483-0ccc-47dc-8270-0c42aa51d172','ec77e117-f603-434b-b678-30313ab426ea')
      THEN (to_jsonb(b)-'court'-'schedule_version'-'updated_at') IS DISTINCT FROM
           (to_jsonb(f)-'court'-'schedule_version'-'updated_at')
           OR f.court <> 3-b.court OR f.schedule_version <> b.schedule_version+2
      ELSE to_jsonb(b) IS DISTINCT FROM to_jsonb(f) END) THEN
    RAISE EXCEPTION 'Unexpected fixture change';
  END IF;
  IF EXISTS (SELECT 1 FROM court_results_before b FULL JOIN public.result_versions r USING(id)
      WHERE to_jsonb(b) IS DISTINCT FROM to_jsonb(r)) THEN
    RAISE EXCEPTION 'Results changed';
  END IF;
  IF EXISTS (SELECT 1 FROM court_audit_before b LEFT JOIN public.admin_audit_log a USING(id)
      WHERE to_jsonb(b) IS DISTINCT FROM to_jsonb(a)) THEN
    RAISE EXCEPTION 'Existing audit changed';
  END IF;
END $$;
SELECT txid_current() AS transaction_id, id,court,schedule_version FROM public.fixtures
WHERE id IN ('27291b93-73d1-4d3e-9195-7753f46fded3','d85f40cb-4e60-459e-a171-d506e816c855','dfeb5483-0ccc-47dc-8270-0c42aa51d172','ec77e117-f603-434b-b678-30313ab426ea');
COMMIT;

