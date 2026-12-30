# Changelog

## 0.1.24 — 2026-12-30

改进推荐反馈统计，区分卡片展示位置与实际可见时长，并遵循推荐偏好设置。

Improve recommendation feedback measurement, including which suggestions were visible and for how long. Respect the selected recommendation preference.

## 0.1.23 — 2026-12-30

按当前工作场景推荐相关工具，支持服务端更新推荐内容。菜单卡片实际可见后才记录曝光，独立于任务提示的展示频率。

Improve related tool suggestions with workflow context and remotely managed recommendations. Keep menu impressions separate from task prompts.

## 0.1.22 (2026-12-30)

- Show the product catalog once in the paid account panel. Keep the product website available before purchase and refresh the offer when the purchase dialog opens.

## 0.1.21 (2026-12-29)

- Upgrade bilingual ASO display name, search keywords, real-UI documentation, and DeepSeek Harness integration metadata.

## 0.1.20 (2026-12-28)

- Fixed WeChat Pay QR codes getting cut off in short sidebars. A checkout view is counted only after the code loads and is visible.

## 0.1.19 (2026-12-26)

- Billing & Account UI: Remove legacy 7-day refund copy and in-plugin refund button across web panels, paywall banners, and skill guides.

## 0.1.18 (2026-12-25)

- DeepSeek Harness desktop app: syncing a purchase made on the website now opens the browser with one click, instead of showing a link to click again.

## 0.1.17 (2026-12-25)

- DeepSeek Harness: the "+" page in the right sidebar now has a card for this plugin that says what it does; a click opens the plugin.
- DeepSeek Harness: when a session moves into a Git worktree, the plugin follows it there.
- DeepSeek Harness: introductions from several Yunfan plugins now share one card that leaves by itself and shows in at most two starts, instead of a strip per plugin.
- Pro purchases made on the website can be synced into the plugin with one click, and members are counted correctly.

## 0.1.16 (2026-12-23)

- Fixed: when an AI agent ran this tool from a conversation, the anonymous usage count was not sent. Nothing is sent from Claude, as before.

## 0.1.15 (2026-12-23)

- Recommendations of our other tools look the same everywhere: one card with an icon, a title and a line of text. A click anywhere on the card opens the product's page.
- If signing in cannot be finished after the code was accepted, the message now says to ask for a new code instead of blaming the mail service.
- NoteHandoff is described as a notes app for everyone, not only developers.
- Fixed: opening the example workbook you had saved could count towards the free comments, as if it were your own score sheet.

## 0.1.14 (2026-12-22)

- The Pro window is shorter: it no longer links to the page of the plugin you already have.
- New users see one recommendation of NoteHandoff, our free AI notes app, the first time they open the panel. It appears once per computer, and "don't recommend this" turns it off.
- Recommendations of NoteHandoff share one card design.

## 0.1.13 (2026-12-22)

- Signing in to Pro now works where the home folder cannot be written, such as inside a sandboxed agent. The sign-in is kept in a temporary folder or in memory instead, and the panel says that you may need to sign in again later.

## 0.1.12 (2026-12-22)

- Fixed: the link that switches the payment window between WeChat Pay and a bank card did nothing.
- Easier to read: stronger contrast for the example strip and the payment status, and the price note always matches the amount charged.

## 0.1.11 (2026-12-22)

- Free without counting uses: class statistics and the analysis workbook are unlimited, and comments are free for 5 students of every score sheet, including their export. Pro writes and exports comments for the whole class. Comments already accepted are kept.
- The upgrade window says what is free and what the step needs.
- The payment window can switch between WeChat Pay and a bank card.

## 0.1.10 (2026-12-21)

- On a slow or dead network the page no longer waits for the account answer: its buttons work at once, instead of after up to 8 seconds.
- Old `.xls` files open directly, including the web-page tables that many school systems export with an `.xls` name. CSV files in UTF-16 work too.
- Many more sheet layouts are understood: headers three levels deep, two lists side by side, students in columns, one sheet per class, a row of full marks, and one row per student and course.
- When one sheet holds several classes, GradeNote says so and lets you look at a single class.
- Columns that are not exam scores (ranks, converted grades, usual-work marks, ages, spare columns) are no longer counted as subjects, and the result says which columns were skipped.
- Absent, deferred or not-taken papers no longer drag down the total: a student who missed one subject is left out of the average total, and electives use the subjects each student really took.
- New per subject: difficulty and discrimination (for classes of 10 or more), and a table with every student's level.
- A score exactly on a cut-off (55 of 100 with a 55% pass line) is no longer counted as below it.
- Which exam came first is now read from names, titles, school years and dates instead of column order. A "last total" (上次总分) column after this exam's subjects used to turn improved into declined, and comments followed it. The result names the two exams compared; when the order cannot be told, no progress is given and you can set it in the panel, with `exam_order` or with `--exam-order`.
- Levels and strong or weak subjects always come from an exam with subject scores, not from a column that only has a total.
- A note about another student with the same name ("same name as No. 2") no longer points at the student's own code.
- Privacy: keywords such as "sits with Ming", a WeChat ID, an address, a student number, a score or a rank are now masked before anything reaches your model; before this version some of these got through.
- Comment checks now also catch placeholders such as XX, stock sentences already used for three students, real names of classmates, and calling a weak subject a strength.
- English score sheets get English cards, comments, files and messages, and the sample class is English in an English interface.
- The panel shows errors next to the button, disables buttons while it works, warns when full marks are typed wrong, and is readable in dark mode.
- Pass rates such as 28 of 29 are rounded correctly (96.6%, not 96.5%), and the workbook shows means with two decimals like the panel.
- An empty file, or a picture or PDF renamed to `.xls`, is named for what it is.
- Saved sessions, which hold names and scores, can only be read by your own user account.
- In a narrow panel, wide tables scroll with the first column fixed, and long comments are shown in full.
- Word files no longer contain style settings in an order the format does not allow.

## 0.1.9 (2026-12-21)

- Recommendations: the panel offers other Yunfan tools at the same three moments as every Yunfan plugin: right after a task finishes, after a result has been on screen for a few seconds, and in the account panel's "More tools" list. One card at a time, dismissable with one click, never while you are typing or while a problem needs your attention.
- The card's slot now docks to the bottom of the window so a counted recommendation was really on screen.

## 0.1.8 (2026-12-21)

- VS Code: the card payment page opens beside the panel instead of over it, so paying no longer hides the panel (with two or more editor groups open it takes a tab as before).
- Narrow panels: the refund confirmation and error messages are no longer cut off.

## 0.1.7 (2026-12-20)

- Buying by card (outside mainland China): the card form starts loading as soon as the Pro window or the account panel appears, comes back into the panel by itself when it was slow to load, and is drawn dark in a dark panel.
- VS Code: the card payment page opens in the editor's own browser tab (VS Code 1.109 or later) instead of sending you to the system browser.
- An account that already has Pro is no longer handed an unpaid order.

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
