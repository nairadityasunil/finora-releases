# Finora releases

This repository holds no code. Each version is a GitHub release with two files from
`desktop/release`, not renamed:

- `Finora-Setup-<version>.exe`
- `latest.yml`

Tag the release `v<version>` and write what changed; customers see that text. Keep it as a draft
until it has been tested as an upgrade from the previous version. To withdraw a bad release, make
it a draft and publish a higher version.
Before publishing: Actions, then **check release**, then Run workflow with the draft's tag.
