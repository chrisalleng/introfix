# Intro Fix

An [Ashita v4](https://www.ashitaxi.com/) addon for the Final Fantasy XI
client that restores variety to the main-menu background scene.

The client seeds its lobby randomizer with the same value at every
startup. This addon replaces that seed with the current Windows tick count when
Ashita loads it, allowing the client's normal scene-selection rules to produce
different intro scenes.

## Installation

1. Create an `addons/introfix` directory in your Ashita installation.
2. Copy `introfix.lua` into that directory.
3. In your Ashita boot script, add `/addon load introfix`.

## License

Licensed under the [GNU General Public License v3.0 only](LICENSE).
