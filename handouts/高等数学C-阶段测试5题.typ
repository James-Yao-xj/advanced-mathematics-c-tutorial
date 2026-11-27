// GoodTypst · 阅读文稿模板（reading）
//
// 版式与样例 Lesson2.typ 完全一致：A4 单栏、纯黑白、ctyp 处理中英混排、
// 页眉一行灰线加居中课程名、页脚居中页码、一级标题自动编号。
//
// 只改下面 4 个变量，上面的样式不要动；正文怎么写见 prompts/reading.md。

#let doc-title = "高等数学 C · 阶段测试"
#let doc-subtitle = "前三章与积分方法"
#let doc-meta = "建议用时 45 分钟 · 满分 100 分"
#let doc-running-header = "高等数学 C · 阶段测试"

#import "@preview/ctyp:0.3.0": ctyp
#let (ctypset, cjk) = ctyp()
#let (song, hei, kai, fang) = cjk
#show: ctypset

#set page(
  paper: "a4",
  margin: (top: 1.7cm, bottom: 1.5cm, left: 1cm, right: 1cm),
  header: context [
    #text(10pt, black)[
      #align(center)[#doc-running-header]]
    #line(length: 100%, stroke: gray)
  ],
  footer: context [
    #set align(center)
    #counter(page).display("1")
  ]
)

#set heading(numbering: "1.")

#align(center)[
  #text(size: 24pt, weight: "bold")[#doc-title]\
  #text(size: 24pt)[#doc-subtitle]
  #v(5pt)
  #text(size: 16pt)[#emph[#doc-meta]]
]

// GoodTypst:content

姓名：#text("____________")　日期：#text("____________")　得分：#text("____________")

本卷共 5 题，均为依据已讲内容编写的测试题。请写出必要的计算或证明过程；不使用计算器。题后留白供作答，不附答案。

*第 1 题（20 分）*　求极限：
$ lim_(x -> 0) (e^x-1-x-x^2/2)/(x-sin x). $
#v(38mm)

*第 2 题（20 分）*　设方程 $e^(x y)+x+y=2$ 在点 $(1,0)$ 附近确定二阶可导函数 $y=y(x)$。

(1) 求 $y'(1)$（8 分）；(2) 求 $y''(1)$（8 分）；(3) 求曲线在 $(1,0)$ 处的切线方程（4 分）。
#v(48mm)

*第 3 题（20 分）*　设 $f$ 在 $[0,1]$ 上连续，在 $(0,1)$ 内可导，且 $f(0)=f(1)=0$。证明：存在 $c in (0,1)$，使
$ (1+c)f'(c)=2f(c). $
#v(38mm)

#pagebreak()
*第 4 题（20 分）*　求不定积分：
$ integral (x^2+1)/(x(x+1)^2) dif x. $
#v(55mm)

*第 5 题（20 分，每小题 10 分）*　求下列不定积分：

(1) $integral sin^3 x cos^2 x dif x$。
#v(45mm)

(2) $integral x/sqrt(x^2+2x+5) dif x$。
#v(45mm)
