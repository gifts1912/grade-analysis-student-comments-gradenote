# Changelog

## Unreleased

## 0.1.6 (2026-12-17)

- The DeepSeek Harness package now names its source repository, so the Harness plugin list can show its version and downloads.

## 0.1.5 (2026-12-17)

- Fixed: in VS Code, links in the panel (the website, buying, other tools) did nothing. They now open in your browser after VS Code asks once.

## 0.1.4 (2026-12-17)

- Fixed: the GradeNote panel did not open in newer DeepSeek Harness versions (0.3.0 and its previews).
- Inside Claude, GradeNote no longer sends any usage counts.

## 0.1.3 (2026-12-17)

- Update public repository and issue tracker links to `https://github.com/gifts1912`.

- Free for your first 5 score sheets, without sign-in. A whole class is one use, and so is everything done on the same sheet within two hours; the built-in example never counts.
- Buying shows the WeChat Pay code at once, also inside Claude and Antigravity. Pro unlocks on payment; linking an email comes afterwards.
- Fixed: `gradenote install cursor` installs into Cursor only, the same as `--hosts cursor`; an unknown host name is an error (exit code 2) instead of installing everywhere. The same goes for `uninstall`.
- Fixed: `gradenote serve <folder>` uses that folder, and a missing folder is reported instead of ignored.

## 0.1.1 (2026-12-14)

- Pro is now a subscription: ¥3.9 / month in mainland China or $19.9 / year elsewhere, with a 7-day free trial for new subscribers. Cancel any time. Earlier one-time purchases remain valid forever. The trial without an account is gone.
- Migrate Official MCP Registry namespace to `com.zhiyuanv/gradenote` and mirror public repo on GitLab.

## 0.1.0

- First public release. Grade analysis and student comments: import a class score sheet, get averages, pass rates, score bands and progress, and draft an end-of-term comment for each student from your keywords. Stats stay local; your model never sees names.
