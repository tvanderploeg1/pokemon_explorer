# Pokemon Explorer (Rails Intro Project)

This project is built for the WEBD-3011 Intro to Rails assignment using Pokemon data.

## Marking Note

The assignment rubric uses the in-app **About page** as the primary documentation location for marking.

- Open `/about` in the running app to review dataset description, data-source details, schema overview, and ERD reference.
- This `README.md` is a quick project guide and launch reference.

## Project Summary

- Primary data source: [PokeAPI](https://pokeapi.co)
- Secondary data source: [Faker](https://github.com/faker-ruby/faker) via `db/seeds.rb`
- Core models: `Pokemon`, `Type`, `Ability`, join models `PokemonType`, `PokemonAbility`, plus `Trainer`
- Key features implemented:
  - Collection and member pages for Pokemon, Types, Abilities
  - Hierarchical navigation between associated records
  - Pagination (`kaminari`)
  - Pokemon name search and type filter
  - Bootstrap-based responsive layout/navigation

## Quick Start

```bash
bundle install
bin/rails db:prepare
bin/rails db:seed
bin/rails server
```

Then open:

- `http://localhost:3000/` (Pokemon index)
- `http://localhost:3000/about` (documentation page used for rubric marking)

## Seed Notes

- `db/seeds.rb` pulls Pokemon API data and creates related types/abilities + joins.
- Faker creates trainer records as the second source.
- The seed script prints row counts to help verify total dataset volume.

## ERD Asset

- ERD file in repo: `pictures/pokemon_explorer_ERD.png`
- About page renders the ERD image for assignment review.
