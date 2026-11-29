// GoodTypst · 阅读文稿模板（reading）
//
// 版式与样例 Lesson2.typ 完全一致：A4 单栏、纯黑白、ctyp 处理中英混排、
// 页眉一行灰线加居中课程名、页脚居中页码、一级标题自动编号。
//
// 只改下面 4 个变量，上面的样式不要动；正文怎么写见 prompts/reading.md。

#let doc-title = "高等数学 C · 课堂小测"
#let doc-subtitle = "定积分与泰勒应用"
#let doc-meta = "45 分钟 · 100 分"
#let doc-running-header = "高等数学 C · 课堂小测"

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
姓名：#text("____________")　日期：#text("____________")

共 5 题，请写出过程，不使用计算器。题目均为与课堂例题平行的自编题。

*第 1 题　积分和（20 分）*

求 $lim_(n -> infinity) sum_(k=1)^n k^2/(n^3+n k^2)$。

#v(56mm)
*第 2 题　对称性（20 分）*

求 $integral_(-1)^1 x^2/(1+e^x) dif x$。

#v(56mm)
#pagebreak()
*第 3 题　分部积分（20 分）*

求 $integral_1^e x ln x dif x$。

#v(56mm)
*第 4 题　变上限积分（20 分）*

设 $F(x)=integral_0^(x^2) e^(t^2) dif t$，求 $F\'(x)$，并求 $lim_(x -> 0) F(x)/x^2$。

#v(56mm)
#pagebreak()
*第 5 题　泰勒应用（20 分）*

（1）求 $lim_(x -> 0) (integral_0^x (ln(1+t)-t+t^2/2)dif t)/x^4$（10 分）。
（2）用三阶泰勒多项式估计 $e^(0.1)$，并证明误差小于 $10^(-5)$（10 分，可使用 $e^(0.1)<1.2$）。

#v(56mm)
