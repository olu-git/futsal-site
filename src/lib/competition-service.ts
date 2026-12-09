import { seasonDisplayName } from "./season-names";
import { competitionRepository, type CompetitionRepository, type CompetitionDataset } from "./competition-repository";
import { calculateStandings } from "./standings";
import { calculateTeamForm, type FormResult } from "./team-form";
import type { CompetitionNight, Division, Fixture, Team } from "./types";

export interface DisplayFixture extends Fixture { home: Team; away: Team; homeForm?: FormResult[]; awayForm?: FormResult[]; }
export interface DisplayRound { night: CompetitionNight; round: number; date: string; fixtures: DisplayFixture[]; }

export function groupRounds(fixtures: DisplayFixture[]): DisplayRound[] {
  const groups = new Map<string, DisplayRound>();
  for (const fixture of fixtures) {
    const key = `${fixture.night}:${fixture.round}:${fixture.date}`;
    const group = groups.get(key) ?? { night: fixture.night, round: fixture.round, date: fixture.date, fixtures: [] };
    group.fixtures.push(fixture);
    groups.set(key, group);
  }
  return [...groups.values()].sort((a, b) => a.date.localeCompare(b.date) || a.round - b.round)
    .map((group) => ({ ...group, fixtures: group.fixtures.sort((a, b) => a.time.localeCompare(b.time) || a.court - b.court) }));
}

const buckleFillInStart = "2026-12-09";
const dreamTeamEntryIds = new Set(["wed-dream-team", "bf6a7c6e-83e0-4d6d-8354-9a89ab679eb3"]);

function buckleFillIn(data: CompetitionDataset) {
  const buckle = data.teams.find(team => team.night === "wednesday" && team.name === "Buckle City");
  const started = buckle && data.fixtures.some(fixture =>
    fixture.date === buckleFillInStart && fixture.status === "completed" &&
    fixture.note?.startsWith("Awarded draw to Buckle City,") &&
    (dreamTeamEntryIds.has(fixture.homeTeam) || dreamTeamEntryIds.has(fixture.awayTeam))
  );

  return (team: Team, date?: string): Team => started && dreamTeamEntryIds.has(team.id)
    && (!date || date >= buckleFillInStart)
    ? { ...team, name: buckle.name, kitColour: buckle.kitColour }
    : team;
}

function displayFixtures(data: CompetitionDataset): DisplayFixture[] {
  const teams = new Map(data.teams.map((team) => [team.id, team]));
  const displayTeam = buckleFillIn(data);
  return data.fixtures.flatMap((fixture) => {
    const home = teams.get(fixture.homeTeam);
    const away = teams.get(fixture.awayTeam);
    if (!home || !away) throw new Error(`Unknown team in fixture ${fixture.id}`);
    if (fixture.status === "scheduled" && (home.active === false || away.active === false)) return [];
    return [{ ...fixture, home: displayTeam(home, fixture.date), away: displayTeam(away, fixture.date), ...(fixture.status === "scheduled" ? {
      homeForm: calculateTeamForm(home.id, fixture, data.fixtures),
      awayForm: calculateTeamForm(away.id, fixture, data.fixtures),
    } : {}) }];
  });
}

export function createCompetitionService(repository: CompetitionRepository) {
  return {
    async getNight(night: CompetitionNight) {
      const data = await repository.readCompetition();
      const displayTeam = buckleFillIn(data);
      const teams = data.teams.filter((team) => team.night === night && team.active !== false).map(team => displayTeam(team));
      const kitColours = Object.fromEntries([
        ...data.teams.filter((team) => team.night !== night),
        ...data.teams.filter((team) => team.night === night),
      ].map((team) => [team.name, team.kitColour]));
      const ladderTeams = data.teams.filter((team) => team.night === night && (team.standingsEligible ?? team.active !== false));
      const divisions = [...new Set(ladderTeams.map((team) => team.division))].sort() as Division[];
      const fixtures = displayFixtures(data).filter((fixture) => fixture.night === night);
      return {
        night, teams, kitColours, formByTeam: Object.fromEntries(ladderTeams.map(team => [team.id, calculateTeamForm(team.id, team, data.fixtures)])),
        seasonName: data.seasonNames?.[night] ? seasonDisplayName(data.seasonNames[night]!) : undefined,
        divisions: divisions.map((division) => ({ division, standings: calculateStandings(night, division, data).map(row => dreamTeamEntryIds.has(row.teamId) ? { ...row, teamName: displayTeam(ladderTeams.find(team => team.id === row.teamId)!).name } : row), teams: ladderTeams.filter((team) => team.division === division).map(team => displayTeam(team)) })),
        results: groupRounds(fixtures.filter((fixture) => fixture.status === "completed")).reverse(),
        upcoming: groupRounds(fixtures.filter((fixture) => fixture.status === "scheduled")),
      };
    },
    async getNextRound() {
      const data = await repository.readCompetition();
      return groupRounds(displayFixtures(data).filter((fixture) => fixture.status === "scheduled"))[0] ?? null;
    },
    getFinals: () => repository.readFinals(),
  };
}

export const competitionService = createCompetitionService(competitionRepository);
