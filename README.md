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

## Releasing

Releases are built by GitHub Actions with the [BigWigs packager](https://github.com/BigWigsMods/packager). Pushing an annotated `v*` tag packages the addon and uploads the zip to CurseForge.

1. After CurseForge approves the project, add a repository secret named `CF_API_KEY` with a CurseForge API token from [authors.curseforge.com](https://authors.curseforge.com/#/settings/api-tokens).
2. `v1.0.0` already points at the 1.0.0 commit, which predates this workflow. After this workflow is on `main` and the project is approved, run **Package and release** from the `main` branch and set the tag input to `v1.0.0`. Do not select the `v1.0.0` tag as the workflow source; that commit has no workflow file.
3. For later versions, update `CHANGELOG.md`, commit to `main`, then push an annotated tag:

```
git tag -a v1.0.1 -m "Level Swim 1.0.1"
git push origin v1.0.1
```

The packager writes the tag name into `## Version: @project-version@`, so tag `v1.0.0` produces version `v1.0.0`. Interface `16001` is packaged as a Forever build, so the zip is named `LevelSwim-v1.0.0-forever.zip`. The workflow always passes CurseForge project ID `1921727`, which is required for the `v1.0.0` manual run because that tagged TOC does not include `X-Curse-Project-ID`.

## License

[MIT](LICENSE)
