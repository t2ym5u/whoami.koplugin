# Changelog

## [1.1.14] - 2026-12-09

### Changed
- Picks up game-common 1.26.0: countdowns and timers measure fractions of a
  second (a round ends on time), and in the board zoom several short drags
  add up.

## [1.1.13] - 2026-12-09

### Changed
- Picks up game-common 1.25.0: board zoom with clue bands on every side,
  board refreshes through the screen.
- The deck names follow their cards since copyrighted characters left them:
  "Storybook characters", "Heroes & villains of fiction", "Fables &
  children's tales", "Classic stories" (were "Pop culture characters",
  "Superheroes & villains", "Cartoons & comics", "Movies & series").
- Content: characters, works and brands under trademark or current copyright
  are gone from every deck, in English and French (Disney/Pixar, Marvel/DC,
  Star Wars, Harry Potter, Tolkien, video-game and toy brands, cartoon and
  comic franchises, copyrighted films and TV series...). Public-domain
  characters stay (fairy tales, myths, classic literature, Sherlock Holmes,
  the 1926 Winnie-the-Pooh).
- The decks keep their size with public-domain cards: "Pop culture
  characters" now draws on classic literature and fairy tales, "Superheroes &
  villains" on legendary and literary heroes and villains plus hero
  archetypes, "Cartoons & comics" on fables, nursery rhymes, puppets,
  public-domain comic strips and cartoon tropes, "Movies & series" on
  public-domain stories, plays, operas and ballets, early silent films and
  film/TV genres and formats.
- Brand names replaced by generic ones (flying disc, sticky tape, insulated
  bottle, hook-and-loop fastener...); theme-park cards replaced.
- Because the decks changed, the order of cards drawn may differ from before.

## [1.1.12] - 2026-12-09

### Changed
- Picks up game-common 1.24.0: a shared Display setting in the menu (larger
  text, thicker grid lines, landscape controls on the left; one choice for
  every game), and the Records screen and Daily Challenge solves where the
  game reports them.

## [1.1.11] - 2026-12-09

### Fixed
- The countdown refreshes only its own box each second instead of the whole
  screen: less ghosting and less work on the reader.
- The countdown reads the clock instead of counting ticks: a slow repaint no
  longer makes the turn longer, and the time the reader sleeps no longer
  counts.

### Changed
- Picks up game-common 1.23.0: timers and play time stop while the reader
  sleeps, and a saved game that can no longer be read offers to start a new
  one instead of keeping the game from opening.


## [1.1.10] - 2026-12-09

### Changed
- Picks up game-common 1.22.1: the category table knows the games released
  on 2026-11-30. No change to this game.

## [1.1.9] - 2026-11-30

### Changed
- Picks up game-common 1.22.0: grid topology and hexagon drawing for the new
  board variants, and the Daily Challenge's board of the day. No change to
  this game.

## [1.1.8] - 2026-11-24

### Changed
- Picks up game-common 1.20.0: a deferred action (timer tick, computer's
  move, card flip) no longer runs once the game is closed or a new game has
  started, and the game is saved a few seconds after a move instead of after
  every one, and at once on close, suspend or power-off.

## [1.1.7] - 2026-11-24

### Changed
- Picks up game-common 1.19.0: with the Dashboard installed, the title bar's
  close icon becomes a house that goes back to it.

## [1.1.6] - 2026-11-24

### Changed
- Picks up game-common 1.18.0: a status line cut off with "…" opens in full
  when tapped, so a long hint can be read.

## [1.1.5] - 2026-11-18

### Changed
- Picks up game-common 1.17.0 (a board redraw fix used by chess, binairo and
  tatami; no change in this game).

## [1.1.4] - 2026-11-12

### Changed
- Picks up game-common 1.16.0: games for two readers (new Two readers
  category) and the shared Start / Join dialog.

## [1.1.3] - 2026-11-09

### Fixed
- A language tried once in the game's Language menu no longer sticks for
  good: the game follows KOReader's language (French when KOReader is in
  French), and a language picked in the game holds until KOReader's language
  changes. A language picked with an earlier version is forgotten once.

## [1.1.2] - 2026-11-04

### Fixed
- A game no longer crashes when an outdated plugin is installed alongside:
  shared modules left behind by an older plugin are replaced by this
  plugin's own copy instead of being used as they are.

## [1.1.1] - 2026-11-04

### Changed
- Uses less memory: the game loads when you open it, not when KOReader
  starts, so it no longer takes memory or startup time while unplayed.

## [1.1.0] - 2026-11-03

### Changed
- Cards no longer come back from one game, or one evening, to the next: the
  game remembers the last 3,000 cards played (per language) and deals the
  ones not seen yet first. A card returns only once every card of the chosen
  categories has been played (with Mix, cards older than the last 3,000 may
  come back a little earlier).
- Needs game-common 1.11.0.

## [1.0.2] - 2026-11-02

### Changed
- Picks up game-common 1.10.0: the shared Tools → Games menu also lists
  the games' new "· multiplayer" entries under Party & quiz.

## [1.0.1] - 2026-11-02

### Changed
- Listed under **Tools → Games**, grouped by category, instead of its own
  entry in the Tools menu (game-common 1.9.1).

## [1.0.0] - 2026-10-30

### Added
- First release: hold the reader facing the others, guess from their clues.
- Hand-over screen and 3-2-1 countdown before each turn; 30/60/90 s timer that
  refreshes only its own area.
- Found / Pass by tapping with the holder's right / left hand (the screen's
  left / right half as the others see it; can be swapped), or with the
  page-turn buttons.
- End-of-turn summary of the found, passed and missed cards; scores per player
  over 1–5 rounds, final ranking.
- 18 categories (multi-select or Mix): 350+ cards each for the nine general ones
  (Famous people, characters, movies, animals, jobs, places, monuments,
  objects, mimes), 200+ for Mythology & legends, Superheroes & villains,
  Cartoons & comics, Sports legends, Inventions & discoveries, Food & dishes,
  Musical instruments, Famous paintings & sculptures, and Kids (easy) — 5690
  English and 5824 French cards, loaded per category.
