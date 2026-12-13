# Grade Analysis & Student Comments · GradeNote

Grade analysis and student comments: import a class score sheet, get averages, pass rates, score bands and progress, and draft an end-of-term comment for each student from your keywords. Stats stay local; your model never sees names.

## Features

- Compute averages, excellent, good, pass and low-score rates, score bands and spread per subject
- Show each student's progress across exams
- Draft a personalized end-of-term comment per student from your keywords, checked for length, banned wording and repetition
- Show grade levels instead of rankings by default
- Statistics are computed on your computer without a model; names are replaced before anything reaches your model

# 成绩分析与学生评语生成 · GradeNote

班主任期末两件事：把成绩表变成一份能看的分析，给每个学生写一段不重样的评语。GradeNote 在本机算统计，评语由你正在用的模型照“事实卡”起草，GradeNote 逐条核对后写成 Word / Excel。统计和评语都仅供参考，需老师复核。

## 能做什么

- **读成绩表**：.xlsx（每次考试一张工作表；或者两行表头，上一行“期中 / 期末”合并单元格、下一行学科；或者“期中语文”这样写在一起的表头）和 .csv（UTF-8 或 GBK）。认得学号、姓名、关键词 / 评语要点列；公式取缓存值；“缺考”“请假”“免考”等记为缺考、不计入实考；“平均分”“合计”这样的统计行跳过；表里的名次列忽略。满分从表头读（“数学（120分）”“数学/150”），读不到就按最高分推断为 100 / 120 / 150 并提醒，也可以自己设。
- **统计（不经过模型）**：每次考试、每科：实考、缺考、均分、中位数、最高、最低、标准差（总体标准差）、优秀率、良好率、及格率、低分率（“一分三率”加良好率），以及分数段。分数线按满分的百分比，默认 85% / 70% / 60% / 40%，可改。
- **等级和进退步**：每个学生每科给“优秀 / 良好 / 合格 / 待提高”。两次以上考试时，按班内标准分（z 分）的变化看进退步，变化超过 0.5 个标准差记为进步或退步——不同考试难度不同，直接比原始分会误导。
- **不排名次**：义务教育学段默认只出等级（教育部办公厅 2025 年的通知要求日常考试实行等级评价，考试结果不排名、不公布）。高中学段老师可以打开名次，名次只出现在老师自己的分析表里，不进评语、不交给模型。
- **期末评语**：每个学生一张事实卡（总体趋势、相对强弱科、各科进退、本次等级、老师写的关键词），姓名换成“学生07”这样的代号。模型照卡写，GradeNote 核对：字数（默认 60–180 字）；不许提名次、分数、和同学比较、贬损用语；不许出现别的学生；依据要是卡上的事实（有关键词时至少用一条）；不许和卡上的进退相反；和已通过的评语两两比较，太像（字的二元组 Jaccard ≥ 0.5）就退回重写。
- **导出**：分析表 .xlsx（成绩概况、分数段带数据条、学生等级、进退步、说明；高中且打开名次时多一张“名次（仅教师）”）；评语 .docx（序号 | 学号 | 姓名 | 评语，A4 表格）和 .xlsx；也可以把评语写进成绩表的副本，只多一列“期末评语”，原表的格式、公式、条件格式都不动，原文件不覆盖。写出的文件都会回读核对。

旧版 .xls 和 WPS 的 .et 请先“另存为” .xlsx。

## 隐私

成绩表在本机读取和统计；写评语时只把事实卡交给你正在用的模型。卡上没有姓名、分数和名次；关键词里出现的同学姓名换成代号，手机号、身份证号、邮箱换成〔手机〕这样的标记。写文件时再把姓名换回。会话记录存在本机 `~/.gradenote/sessions/`（主目录写不进时改存本用户的临时目录），最多保留 20 份。GradeNote 本身不调用任何模型。

## 在哪里用

| 宿主 | 用法 |
| --- | --- |
| Cursor、Claude Code、Codex | `node dist/bin/gradenote.cjs install` 登记 MCP 服务，对模型说“分析一下这份成绩表，再给每个学生写期末评语”。工具：`analyze_grades`、`get_comment_cards`、`submit_comments`、`export_comments`、`open_gradenote_panel` |
| DeepSeek Harness | 插件包 `dsh-grade-analysis-student-comments-gradenote`：模型技能、右侧栏页面、`/gradenote file=<成绩表>` 指令 |
| 本机页面 | `gradenote serve`：选成绩表、看统计和分数段、进退步、逐条改评语（同样核对）、下载四种文件；“一键示例”用的是随包的虚构班级 |
| 命令行 | 见下 |

```sh
gradenote analyze --file 初二3班成绩.xlsx --json              # 统计，写 初二3班成绩-成绩分析.xlsx
gradenote analyze --file 成绩.xlsx --stage high --ranks       # 高中：名次只在老师自己的分析表里
gradenote analyze --file 成绩.csv --full 语文=120,数学=120 --lines 90,75,60,40
gradenote cards --session <编号> --json                       # 下一批事实卡（含被退回的和原因）
gradenote submit --session <编号> --comments comments.json --json
gradenote export --session <编号> --format both --into-source # 评语 docx + xlsx + 写回副本
gradenote demo                                                # 用虚构班级跑一遍
```

评语格式：`[{"code":"学生07","comment":"〔学生07〕同学，……","basis":["F2","K1"]}]`。

## 局限

- 表头靠规则识别，特别花哨的表（多层表头、学生按列排）可能认不出，请把表整理成“一行一个学生”。
- 满分推断只看最高分；附加题、折算分请手动设满分。
- 相似度只比字面，意思雷同但换了说法的评语查不出来；评语内容是否得体、是否符合学生实际，要老师通读。
- 不排名次、不预测升学、不评价老师。

## Install

### DeepSeek Harness

```bash
dsh plugin --profile web add dsh-grade-analysis-student-comments-gradenote
```

### Claude Code, Codex and Cursor

```bash
npx -y grade-analysis-student-comments-gradenote-mcp@latest install
```

The same program also runs as `gradenote mcp` after install. Files stay on this computer.

## Example

Open the product page for a worked example and the current version: https://zhiyuanv.com/gradenote.html

```bash
gradenote --help
```
