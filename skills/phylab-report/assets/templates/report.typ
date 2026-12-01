// 保留原模板的栏目与评分示例，实际要求以当前课程为准。
#let phylab(
  name: "实验名称",
  instructor: "指导教师",
  class: "班级",
  desk-id: "实验桌号",
  author: "姓名",
  author-id: "学号",
  date: none,
  week: "",
  am-pm: "",
  body
) = {
  let 小初 = 36pt
  let 三号 = 16pt
  let 小三 = 15pt
  let 四号 = 14pt
  let 小四 = 12pt
// 设置字体和基本文本格式
set text(font: ("Times New Roman", "Songti SC"), size: 四号)
show raw: set text(font: "Menlo", size: 10pt)

// 设置段落格式
set par(first-line-indent: 2em)

import "@preview/numbly:0.1.0": numbly
set heading(numbering: numbly(
  "一、",
  "{2}.",
  "{2}.{3}",
))

// 一级标题设置（章节标题）
show heading.where(level: 1): set heading(numbering: "一、")
show heading.where(level: 1): set text(
  stroke: 0.03em,
  font: "Heiti SC",
  size: 三号,
)
show heading.where(level: 1): set block(
  spacing: 1.5em,
  above: 1em,
  below: 1em
)

// 二级标题设置（小节标题）- 独立编号
show heading.where(level: 2): set text(
  stroke: 0.02em,
  font: "Songti SC",
  size: 四号
)
show heading.where(level: 2): set block(
  spacing: 1em,
  above: 0.8em,
  below: 0.8em
)

// 三级标题设置（子小节标题）- 独立编号

show heading.where(level: 3): set text(
  font: "Songti SC",
  size: 小四
)

show heading.where(level: 3): set block(
  spacing: 0.9em,
  above: 0.7em,
  below: 0.7em
)
  // 设置纸张大小与页边距
  set page(paper: "a4", margin: (top: 2.54cm, bottom: 2.54cm, left: 1.91cm, right: 1.91cm), numbering: (..args) => {
    let ind = args.pos().at(0)
    if ind > 1 {
      "第" + str(args.pos().at(0) - 1) + "页"
    }
  })

  // 封面部分开始
  set text(stroke: 0.03em, size: 三号)
  set align(center)
  set box(stroke: (bottom: 1pt), inset: (bottom: 20%, left: -10%, right: -10%))
  v(0.2fr)
  v(0.15fr)
  text("物 理 实 验 报 告", size: 小初, tracking: -0.02em)
  v(0.8fr)
  [#box("实验名称：", stroke: none) #box(name, width: 7cm)]
  v(0.5cm)
  [#box("实验桌号：", stroke: none) #box(desk-id, width: 7cm)]
  v(0.5cm)
  [#box("指导教师:", stroke: none) #box(instructor, width: 7cm)]

  set text(size: 四号)
  v(0.4fr)
  [#box("班级:", stroke: none) #box(class, width: 8.4cm)]
  v(.1cm)
  [#box("姓名:", stroke: none) #box(author, width: 8.4cm)]
  v(.1cm)
  [#box("学号:", stroke: none) #box(author-id, width: 8.4cm)]

  v(0.5fr)
  [#box("实验日期：", stroke: none) #box(if date == none { "____" } else { str(date.year()) }, width: 3em) #box("年", stroke: none) #box(if date == none { "__" } else { str(date.month()) }, width: 1.5em) #box("月", stroke: none) #box(if date == none { "__" } else { str(date.day()) }, width: 1.5em) #box("日", stroke: none) #h(1cm) #box("星期", stroke: none) #box(if date == none { "__" } else { "一二三四五六日".clusters().at(date.weekday() - 1) }, width: 1em) #box(am-pm, stroke: none, width: 2em)]

 v(1cm)
 [#box("浙江大学物理实验教学中心", stroke: none)]


  // 封面部分结束
  pagebreak()
  set text(stroke: none)
  set align(left)
  set text(size: 小四)
  body
}

// 单文件模板；将以下占位文字替换为本次实验信息。
// 日期确认后，将 none 改为 datetime(year: ..., month: ..., day: ...)；不自动填入当天日期。
#show: phylab.with(
  name: "实验名称",
  instructor: "指导教师",
  class: "班级",
  desk-id: "实验桌号",
  author: "姓名",
  author-id: "学号",
  date: none,
  week: "",
  am-pm: "",
)

// 正文样式在封面之后生效，可按课程要求调整。
#set page(margin: (x: 2.35cm, top: 2.45cm, bottom: 2.5cm))
#set text(size: 12.5pt, lang: "zh")
#set par(justify: true, first-line-indent: (amount: 2em, all: true),
  leading: 0.86em, spacing: 0.94em)
#set box(stroke: none, inset: 0pt)
#show heading: set par(first-line-indent: 0pt)
#show heading.where(level: 1): set block(above: 1.65em, below: 1.05em)
#show heading.where(level: 2): set block(above: 1.45em, below: 0.8em)
#show math.equation.where(block: true): set block(above: 0.85em, below: 0.85em)
#show list: set par(first-line-indent: 0pt)
#show table: set par(first-line-indent: 0pt, leading: 0.60em)
#set table(stroke: 0.5pt, inset: (x: 5pt, y: 5.8pt), align: center + horizon)
#show figure: set par(first-line-indent: 0pt)
#show figure: set block(above: 1.15em, below: 1.15em)
#set figure(gap: 0.7em)
#show figure.caption: set text(size: 10.5pt)
#show figure.where(kind: table): set figure.caption(position: top)

= 预习报告（10分）
（注：将已经写好的“物理实验预习报告”内容拷贝过来）
== 实验综述（5分）
（自述实验现象、实验原理和实验方法，包括必要的光路图、电路图、公式等。不超过500字。）

== 实验重点（3分）
（简述本实验的学习重点，不超过100字。）
== 实验难点（2分）
（简述本实验的实现难点，不超过100字。）

#pagebreak(weak: true)
= 原始数据（20分）
（将有老师签名的“自备数据记录草稿纸”的扫描或手机拍摄图粘贴在下方，完整保留姓名，学号，教师签字和日期。）
// 可在照片下方排对应读数表，方便核对。

#pagebreak(weak: true)
= 结果与分析（60分）

== 数据处理与结果（30分）
（列出数据表格、选择适合的数据处理方法、写出测量或计算结果。）

== 误差分析（20分）
（运用测量误差、相对误差或不确定度等分析实验结果，写出完整的结果表达式，并分析误差原因。）
== 实验探讨（10分）
（对实验内容、现象和过程的小结，不超过100字。）

// 题目较长时，可在此处加入 #pagebreak(weak: true)。
#set par(leading: 1.02em, spacing: 1.18em)
#show heading.where(level: 2): set block(above: 2.1em, below: 0.95em)
= 思考题（10分）
（解答教材或讲义或老师布置的思考题，请先写题干，再作答。）
