# Level Swim

A World of Warcraft addon for anyone who swims, druids in Aquatic Form most of all. While you are swimming it shows a **Level** button; click it and your swimming pitch snaps to horizontal, so you stop drifting up out of the water or down toward the bottom.

## Features

- **One click to level out**: your character and camera snap to horizontal, then the camera is free again.
- **Only there when you need it**: the button shows while you are swimming and hides when you leave the water.
- **Movable**: drag the button to where you want it.
- **Easy to dismiss**: type `/levelswim` to hide the button, and again to bring it back. The choice is remembered.
- **Zero setup**: no options window; it works as soon as it is installed.

## Good to know

Clicking the button also turns your character to face where the camera is pointing, the same as tapping the right mouse button.

## Install

Get it from CurseForge, or copy this folder into `Interface/AddOns/` as `LevelSwim`.

## Release

The repository secret `CF_API_KEY` is already set. Push an annotated `v*` tag that matches the new `CHANGELOG.md` entry, or open **Actions** → **release** → **Run workflow** and enter an existing tag.

The packager builds the zip from that tag, uploads it to CurseForge project `1921727`, and creates a GitHub release for the same tag. Later tags read the project id from `LevelSwim.toc`. The workflow also passes `-p 1921727` so a tag whose TOC predates that field still uploads.

To package a tag and create only the GitHub release, run the workflow with **skip_curseforge** checked. That path passes `-L` to the packager, which skips the CurseForge upload.

`v1.0.0` was tagged on `main` before this workflow and the TOC project id landed, so that existing tag will not start a release on its own. Leave the tag where it is. `v1.0.0` is already on CurseForge and already has a GitHub release.

## License

[MIT](LICENSE)
