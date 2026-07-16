# makora

runs pekora 2021 on your mac. no setup, no messing with wine, none of that. u just open the app and it sorts everything out for u.

made by qatual — https://qatual.net

## how it works

open makora once and it sets everything up:

- installs whatever ur missing (command line tools, homebrew, rosetta if ur on apple silicon, wine)
- makes its own wine setup so it doesnt touch anything else on ur mac
- installs the pekora client
- hooks makora up as the handler for `pekora-player://` links

after that u just play from the site. when u hit play, ur browser hands the link to makora, it throws up a clean makora loading screen (no pekoras installer window), boots the game behind it, and drops the loading screen once the game's up.

## playing

1. head to https://pekora.zip and log in
2. pick a game and hit play
3. ur browser asks to open makora — hit open
4. game boots up, no installer popup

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
build.sh              builds the app
logo.png              the icon
Pekora2021.exe        the pekora installer
src/makora.applescript  the app itself, catches pekora-player:// links
src/console           first-time setup (deps, install, hookup)
src/play              forwards a play link into wine
src/splash.js         the makora loading screen
src/common            shared wine bits
```

## needs

macos 11 or newer, intel or apple silicon. everything else it grabs for u.

## license

mit, do whatever u want with it just pls credit me.
