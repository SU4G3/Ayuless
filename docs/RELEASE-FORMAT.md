# README and release format

Keep these conventions for future Ayuless releases. Update facts and versions;
preserve the layout. Never include private reports, logs, credentials or signing
keys in public files.

## README

1. Centered default Ayuless logo, project name, one short EN/RU description.
2. Release / Android / license / CI badges; APK, Obtainium, Telegram and changelog
   links immediately visible. Preserve `#русский` and `#english` anchors.
3. Three existing feature screenshots, never the removed Durov chat photo.
4. Russian section, then equivalent English section. Each contains the release /
   Telegram base / Android minimum line, a brief description, a compact feature
   table, installation/updates and privacy/limits. Keep feature rows equivalent.
5. Shared APK verification, source build, contribution, credits and license sections.
6. State the real published Ayuless version separately from Android's Telegram
   versionName/versionCode. Never call unpublished development work a release.
7. Keep download names `Ayuless-vX.Y.Z.apk`, tags `vX.Y.Z`, package ID
   `org.ayuless.messenger`, and the tested Obtainium import link/config.
8. State signature compatibility accurately. Ordinary GitHub release updates keep
   data. Actions/test signatures can require reinstalling; warn about secret-chat
   loss before suggesting uninstall. Do not promise complete anonymity or a store
   listing that does not exist.

Layout references reviewed: [Forkgram](https://github.com/Forkgram/TelegramAndroid),
[Nekogram](https://github.com/Nekogram/Nekogram),
[exteraGram](https://github.com/exteraSquad/exteraGram). These are README layout
references; implementation code and wording are not copied.

## Changelog, GitHub release and Telegram post

Display title: `Ayuless X.Y.Z`, no `v`. Put `Telegram A.B.C • Android N+` in italics
below it. Use Russian first, English second, with equivalent bullet count/order.
Each language has its own blockquote containing all changes and any necessary
migration note. Language headings stay outside quotes. End with the clickable
`GitHub Release` link. Do not repeat initial 1.0.0 signing migration as if the key
changed again.

```markdown
**Ayuless X.Y.Z**
*Telegram A.B.C • Android N+*

🇷🇺 **Что нового**

> • <Изменение>

🇬🇧 **What's new**

> • <Matching change>

[GitHub Release](https://github.com/SU4G3/Ayuless/releases/tag/vX.Y.Z)
```

In `docs/CHANGELOG.md`, use `## Ayuless X.Y.Z — YYYY-MM-DD`, retain older entries,
and optionally include Android versionCode in the base line. GitHub release notes
may add verification/provenance and installation details after the language blocks.
A separate APK caption must fit 1024 UTF-16 units; shorten both languages equally.
Never invent changes, tests or a successful device check.

## Release verification

- Use a successful, identified Actions build matching the release's application
  and build inputs. Documentation changes do not require recompiling identical code.
- Public APKs use the existing private release key; Actions test signatures are
  not the release identity. Remove test signature entries before re-signing and
  verify all non-signature ZIP entry contents still match the tested artifact.
- Verify package, versionName, increasing versionCode, minSdk, four ABIs, 16 KB
  alignment and the release certificate with `apksigner verify`.
- Prepare `SHA256SUMS.txt` and `UPSTREAM.md` with `Tools/release/prepare_metadata.py`
  using the exact upstream commit. Include the public certificate, never its key.
- Tag the final source/documentation commit, publish a stable release, and verify
  asset names/digests plus the Obtainium stable-release filter. Keep releases
  immutable unless correcting an explicitly identified issue.
