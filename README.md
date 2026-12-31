# Level Swim

A World of Warcraft addon that shows a **Level** button while you swim. Click it and your swimming pitch snaps to horizontal, so you stop drifting up out of the water or down toward the bottom.

> **Screenshot still needed.** `docs/images/swim-after-level.png` has not been captured yet. See [docs/SCREENSHOTS.md](docs/SCREENSHOTS.md).

![Placeholder: character swimming horizontally after clicking Level. Image still needs capturing.](docs/images/swim-after-level.png)

## Features

- **One click to level out**: your character and camera snap to horizontal, then the camera is free again.
- **Only there when you need it**: the button shows while you are swimming and hides when you leave the water.
- **Movable**: drag the button to where you want it.
- **Easy to dismiss**: type `/levelswim` to hide the button, and again to bring it back. The choice is remembered.
- **Zero setup**: no options window and no keybind; it works as soon as it is installed.

## How leveling works

The **Level** button appears only while you are swimming, unless you have dismissed it. Clicking it levels your swimming pitch, then leaves the camera free so you can look up or down again. The click does not keep you locked to horizontal.

## Usage

1. Swim into water deep enough that you are swimming, not wading. The **Level** button appears in the lower center of the screen.
2. Face the way you want to go, then click **Level**. Your swimming pitch snaps to horizontal.
3. Drag the button with the left mouse button to move it. The new spot lasts until you reload or log out.
4. Type `/levelswim` to hide the button. Type it again to show it while swimming. Chat confirms which state you chose.

> **Screenshot still needed.** Before-and-after pitch shots, the moved button, and the dismissed state are listed in [docs/SCREENSHOTS.md](docs/SCREENSHOTS.md).

![Placeholder: swimming pitched up or down, with the Level button visible. Image still needs capturing.](docs/images/swim-before-level.png)

## Install

Get it from [CurseForge](https://www.curseforge.com/wow/addons/levelswim) with the CurseForge app, or install by hand:

1. Download the zip from CurseForge or from [GitHub releases](https://github.com/DaltonDayton/LevelSwim/releases).
2. Extract it so the addon folder is `Interface/AddOns/LevelSwim`.
3. Confirm that folder contains `LevelSwim.toc`, then restart the game or type `/reload`.

## Known limitations

- **Level** works once per click. Looking up or down afterward pitches you again.
- Clicking **Level** also turns your character to face the camera, the same as tapping the right mouse button, unless you were already mouse-looking.
- The button position is not saved. After a reload it returns to the lower center of the screen.
- There is no keybinding and no options panel. `/levelswim` only hides or shows the button.

## Release

The repository secret `CF_API_KEY` is already set. Push an annotated `v*` tag that matches the new `CHANGELOG.md` entry, or open **Actions** → **release** → **Run workflow** and enter an existing tag.

The packager builds the zip from that tag, uploads it to CurseForge project `1921727`, and creates a GitHub release for the same tag. Later tags read the project id from `LevelSwim.toc`. The workflow also passes `-p 1921727` so a tag whose TOC predates that field still uploads.

To package a tag and create only the GitHub release, run the workflow with **skip_curseforge** checked. That path passes `-L` to the packager, which skips the CurseForge upload.

`v1.0.0` was tagged on `main` before this workflow and the TOC project id landed, so that existing tag will not start a release on its own. Leave the tag where it is. `v1.0.0` is already on CurseForge and already has a GitHub release.

## License

[MIT](LICENSE)
