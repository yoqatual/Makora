# makora

runs pekora 2021 on your mac. no setup, no messing with wine, none of that. u just open the app and it sorts everything out for u.

made by qatual — https://qatual.net

## what it does

- opens a lil console window and runs everything from there
- installs whatever ur missing (command line tools, homebrew, rosetta if ur on apple silicon, wine)
- makes its own wine setup so it doesnt touch anything else on ur mac
- the game is tied to that console, so when u close the console the game closes too and nothing gets left running in the background
- uses logo.png as the icon

## building it

```
./build.sh
```

that drops makora.app right in the folder. it makes the icon from logo.png and packs everything together.

## running it

just open makora.app. first time takes a couple mins cause its pulling down wine and stuff, after that its quick since its all already there.

if macos cries about it being unsigned, right click it and hit open, or run this:

```
xattr -dr com.apple.quarantine Makora.app
```

## whats in here

```
build.sh          builds the app
logo.png          the icon
Pekora2021.exe    the game
src/              the guts (launcher, console, plist)
```

## needs

macos 11 or newer, intel or apple silicon. everything else it grabs for u.

## license

mit, do whatever u want with it just pls credit me.
