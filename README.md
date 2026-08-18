# Intro Fix

An [Ashita v4](https://www.ashitaxi.com/) addon for the Final Fantasy XI
client that restores variety to the main-menu background scene.

At some point, the RNG seed that determines which seed is shown in the main menu
on first login broke. That's why you always see Gustaberg on first login!

You might have noticed that when you log out you'll see regions that aren't
Gustaberg first. This addon restores that behavior to first login as well,
by replacing the poorly seeded RNG value with a generated one.

## Installation

1. Open the [Releases](https://github.com/chrisalleng/introfix/releases) page.
2. Download the latest zip from the latest release's **Assets** section.
3. Extract the `introfix` directory into your Ashita `addons` directory.
4. In your Ashita boot script, add `/addon load introfix`.
5. Enjoy the scenery for 2 seconds as you mash enter to login!

## License

Licensed under the [GNU General Public License v3.0 only](LICENSE).
