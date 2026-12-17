# Water Tracker

A [Rainmeter](https://www.rainmeter.net/) skin that counts the glasses of water you drink each day, styled after OxygenOS. It comes with a history calendar and drink reminders.

## Features

- **Daily count**: log a glass with one click and see your progress towards a goal of 1 to 12 glasses.
- **History calendar**: each day is colored by progress. Select a day to see the times you drank or to correct its count.
- **Reminders**: a banner on the widget and an optional Windows notification, with an adjustable interval and active hours.
- **Themes**: dark or light, with a red or blue accent.
- **Languages**: English and Indonesian.

## Requirements

- Windows 10 or later
- Rainmeter 4.5 or later

## Installation

1. Download a package from the [Releases](https://github.com/BeniTama/tracker-minum-air-rainmeter/releases) page. The `_EN` package starts in English and `_ID` in Indonesian; they are otherwise the same.
2. Open the `.rmskin` file and click **Install**.

**Updating?** Installing replaces the old skin folder. Copy `@Resources\History.txt` somewhere safe first, put it back afterwards, then refresh the skin.

## Usage

| To | Do this |
|---|---|
| Log or remove a glass | Click the drink button or the minus button |
| Set today's count directly | Click a segment of the progress bar |
| Change the daily goal | Scroll over the large number, or right-click the widget |
| Open the calendar | Click the calendar button |
| Set up reminders | Click the bell |
| Change theme, accent or language | Right-click the widget |

One glass is 250 ml. To change that, edit `GlassSize` in `WaterTracker.ini` and refresh the skin.

## Your data

Your history stays on your computer, in `@Resources\History.txt`. Each line is one day:

```
2026-11-12=5|08:10,09:30,11:02,13:40,15:15
```

## Building the packages

Run this in Git Bash on Windows 10 or later:

```bash
./build.sh
```

The packages are written to `dist/`. The version number comes from `WaterTracker.ini`.

## License

[CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/)
