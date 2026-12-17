# Grade Analysis & Student Comments · GradeNote (`dsh-grade-analysis-student-comments-gradenote`)

Class grade analysis and end-of-term comments inside DeepSeek Harness:

- Statistics without a model: import an .xlsx / .csv score sheet (one or more exams) and get, per subject, mean, median, standard deviation, excellent / good / pass / low-score rates and score bands, plus each student's progress (change of in-class z-score), written to an analysis .xlsx.
- Levels instead of ranks by default; ranks only for senior high when the teacher turns them on, and only in the teacher's own workbook.
- Comments: GradeNote gives the model one fact card per student (trend, strong / weak subject, levels, the teacher's keywords; names replaced by codes). It checks length, banned wording (ranks, scores, comparing classmates), basis and pairwise similarity, sends rejected ones back, then puts the names back and writes .docx / .xlsx or a new column in a copy of the score sheet.
- Right sidebar: a GradeNote button on open files and a "Try Demo" pill; statistics, bands, progress, editable comments and downloads.
- `/gradenote file=<score sheet>` command.

The sheet is read and analyzed on your computer; only the fact cards go to your model, never names, scores or ranks. Results are a reference; review the comments before use.

https://zhiyuanv.com/gradenote.html
