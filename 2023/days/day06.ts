import { assertEquals } from "@std/assert";

const EXAMPLE_INPUT = `
Time:      7  15   30
Distance:  9  40  200
`;

const PUZZLE_INPUT = `
Time:        53     91     67     68
Distance:   250   1330   1081   1025
`;

interface Race {
  Time: number;
  Distance: number;
}

const RACE_REGEX = /(\w+):(.+)/;

function parseSeparateRaces(input: string): Race[] {
  const races: Race[] = [{ Time: 0, Distance: 0 }];

  input.split("\n")
    .forEach((line) => {
      if (!line) return;

      const match = line.match(RACE_REGEX);
      if (!match) return;

      const key = match[1] as "Time" | "Distance";
      const values = match[2].replace(/\W+/g, " ").trim().split(" ").map((n) =>
        parseInt(n, 10)
      );

      values.forEach((v, i) => {
        if (!races[i]) races.push({ Time: 0, Distance: 0 });
        races[i][key] = v;
      });
    });

  return races;
}

function parseOneRace(input: string): Race {
  const race: Race = {
    Time: 0,
    Distance: 0,
  };

  input.split("\n")
    .forEach((line) => {
      if (!line) return;

      const match = line.match(RACE_REGEX);
      if (!match) return;

      const key = match[1] as "Time" | "Distance";
      const value = parseInt(match[2].replace(/\W+/g, "").trim(), 10);
      race[key] = value;
    });

  return race;
}

function calculateDistance(timeHeld: number, raceTime: number): number {
  return (raceTime - timeHeld) * timeHeld;
}

function countAmountOfWinOptions(race: Race): number {
  const winOptions = [];

  for (let timeHeld = 0; timeHeld < race.Time; timeHeld++) {
    const distance = calculateDistance(timeHeld, race.Time);
    if (distance > race.Distance) {
      winOptions.push(timeHeld);
    }
  }

  return winOptions.length;
}

function calculateMarginOfErrorOnRaces(input: string): number {
  const races = parseSeparateRaces(input);

  const amounts = races.map(countAmountOfWinOptions);

  return amounts.reduce((prev, cur) => prev * cur);
}

function calculateMarginOfErrorOnRace(input: string): number {
  const race = parseOneRace(input);

  return countAmountOfWinOptions(race);
}

Deno.test("Day 06", () => {
  assertEquals(calculateMarginOfErrorOnRaces(EXAMPLE_INPUT), 288);
  assertEquals(calculateMarginOfErrorOnRaces(PUZZLE_INPUT), 625968);
  assertEquals(calculateMarginOfErrorOnRace(EXAMPLE_INPUT), 71503);
  assertEquals(calculateMarginOfErrorOnRace(PUZZLE_INPUT), 43663323);
});
