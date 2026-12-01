# 项目约定与排版起点

以下是可采用的相对目录结构；先看当前项目，不要求已有项目改名，也不依赖某位作者的报告文件。

| 内容 | 目录起点 |
|---|---|
| 当前课件、通用要求 | `PPT/` 或项目实际资料目录 |
| 原始照片、核对读数及参数来源 | `data/` |
| 计算脚本、完整精度结果 | `analysis/` |
| 软件图 SVG、PNG | `analysis/figures/` |
| 可编辑报告 | `typ/` |
| 预习／正式模板 | `Template/PreviewTemplate/`、`Template/ReportTemplate/` |
| 按需导出的预习／正式 PDF | `preview/`、`report/` |

参考同项目报告的结构、简洁风格和适用脚本；封面信息按主技能的询问与沿用规则处理，本次读数和测量参数独立核对。

## 结构、封面与命名

章节与评分以当前教师要求为准。一种评分起点是：预习10分、原始数据20分、结果与分析60分、思考题10分；结果与分析又含数据处理30分、误差分析20分、实验探讨10分。它不是所有课程的固定结构。

正式报告可将原始记录另起一页，上方放清晰的签字照片，下方排对应的读数表，便于逐项核对。记录较多时让表格续页并重复表头。数据处理页把关键代入式、拟合图和结果解释放在一起。误差分析与实验探讨可以同页，较长的思考题可另起一页。篇幅较短时相邻内容可接排，以读数、图中文字和公式清楚为准。

使用项目现有模板。没有模板时，可复制技能附件中的 [预习报告模板](../assets/templates/prelab.typ) 或 [正式报告模板](../assets/templates/report.typ)，两者均为单文件，个人字段为占位文字、日期留空；按当前课程要求填写封面与栏目。若模板函数为 `phylab`，核对 `name`、`instructor`、`class`、`desk-id`、`author`、`author-id`、`date`、`week`、`am-pm`。字段值按主技能“封面信息”的规则询问或沿用，正式报告与对应预习报告保持一致；技能与模板不预置个人信息。

无另行规定时，PDF 使用 `姓名+学号+实验名称+第N周.pdf`，正式报告放 `report/`，预习报告放 `preview/`。例如 `report/姓名+学号+实验名称+第N周.pdf`，各字段替换为当前报告已确认的值；周次不照抄旧文件后缀。

## Typst 排版起点

以下是 A4 正式报告正文的排版起点。在目标报告的封面模板调用之后设置，沿用课程指定的封面和页码。中文字体选本机可用的宋体类字体，课程如有指定字号或页边距，优先采用指定值。

```typst
#set page(margin: (x: 2.35cm, top: 2.45cm, bottom: 2.5cm))
#set text(size: 12.5pt)
#set par(justify: true,
  first-line-indent: (amount: 2em, all: true),
  leading: 0.86em, spacing: 0.94em)
#show heading: set par(first-line-indent: 0pt)
#show heading.where(level: 1): set block(above: 1.65em, below: 1.05em)
#show heading.where(level: 2): set block(above: 1.45em, below: 0.8em)
#show math.equation.where(block: true): set block(above: 0.85em, below: 0.85em)
#show list: set par(first-line-indent: 0pt)
#set list(indent: 1em, body-indent: 0.55em,
  tight: false, spacing: 0.6em)
#show table: set par(first-line-indent: 0pt, leading: 0.60em)
#set table(stroke: 0.5pt,
  inset: (x: 5pt, y: 5.8pt), align: center + horizon)
#show figure: set par(first-line-indent: 0pt)
#show figure: set block(above: 1.15em, below: 1.15em)
#set figure(gap: 0.7em)
#show figure.caption: set text(size: 10.5pt)
#show figure.where(kind: table): set figure.caption(position: top)
```

源码相邻条目之间留空行。使用宽度 `100%` 的块承载居中公式或表题，避免按内容宽度收缩造成偏左。短表可用 `breakable: false`，长表或整个章节允许合理分页。

较长的代入式单独居中一行。带不确定度的短结果宜与单位一起换行，可用 `#box(stroke: none, inset: 0pt)[…]` 包住整组。拟合图可从正文宽度的 90%–95% 起调，为坐标和残差留出空间。思考题可将 `leading` 放宽到 `1.02em`、`spacing` 放宽到 `1.18em`，每题题干与首段回答同页。

照片只去掉无关背景，不裁掉测量曲线和必要标识。用排版视窗时检查继承的边线、内边距及图片尺寸约束，防止模板封面样式影响照片。软件图优先 SVG，附 PNG 便于检查；Matplotlib 字体须实际可用，SVG 可设 `svg.fonttype: path` 嵌入字形。

## 验证与导出

在项目根目录运行，下列占位路径按实际文件替换。每次检查使用新目录，避免将旧页计入本次结果。

```sh
check_dir=$(mktemp -d)
typst compile --root . --format png --ppi 110 \
  'typ/实验名称-实验报告.typ' \
  "$check_dir/page-{p}.png"
```

查看整份缩略图，再检查实际页面中的原始记录、照片图注、公式与表格。只有当前任务明确要求 PDF 导出时运行：

```sh
typst compile --root . 'typ/实验名称-实验报告.typ' \
  'report/姓名+学号+实验名称+第N周.pdf'
```

重新打开成品，检查页数并渲染实际 PDF，确认字体、图片、公式、页码和分页。已有 PDF 不等于编辑任务有新的导出要求。工具使用当前环境中已确认可用的版本，不固化个人缓存路径。
