// GoodTypst · 阅读文稿模板（reading）
//
// 版式与样例 Lesson2.typ 完全一致：A4 单栏、纯黑白、ctyp 处理中英混排、
// 页眉一行灰线加居中课程名、页脚居中页码、一级标题自动编号。
//
// 只改下面 4 个变量，上面的样式不要动；正文怎么写见 prompts/reading.md。

#let doc-title = "高等数学 C · 小测解析"
#let doc-subtitle = "定积分与泰勒应用"
#let doc-meta = "对应 45 分钟课堂小测"
#let doc-running-header = "高等数学 C · 小测解析"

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
#let answer(body)=text(fill: rgb("#C00000"))[#body]
= 第 1 题　积分和（20 分）
求 $lim_(n -> infinity) sum_(k=1)^n k^2/(n^3+n k^2)$。

#answer[原和 $=1/n sum_(k=1)^n (k/n)^2/(1+(k/n)^2)$，极限为 $integral_0^1 t^2/(1+t^2)dif t=[t-arctan t]_0^1=1-pi/4$。步长和函数识别 10 分，积分计算 10 分。]

= 第 2 题　对称性（20 分）
求 $integral_(-1)^1 x^2/(1+e^x) dif x$。

#answer[令 $t=-x$，同一积分还等于 $integral_(-1)^1 (t^2 e^t)/(1+e^t)dif t$。两式相加得 $2I=integral_(-1)^1 t^2 dif t=2/3$，所以 $I=1/3$。换元 8 分，相加化简 8 分，结果 4 分。]

#pagebreak()
= 第 3 题　分部积分（20 分）
求 $integral_1^e x ln x dif x$。

#answer[取 $u=ln x$、$dif v=x dif x$，得 

$ I=[x^2/2 ln x]_1^e-1/2 integral_1^e x dif x=e^2/2-(e^2-1)/4=(e^2+1)/4 $

。分部积分列式 10 分，积分与端点计算 10 分。]

= 第 4 题　变上限积分（20 分）
设 $F(x)=integral_0^(x^2) e^(t^2) dif t$，求 $F\'(x)$，并求 $lim_(x -> 0) F(x)/x^2$。

#answer[链式法则给 $F\'(x)=2x e^(x^4)$（10 分）。对 $x!=0$，积分中值定理给 $F(x)/x^2=e^(xi^2)$，其中 $0<xi<x^2$，故极限为 $1$（10 分）。也可将 $t=x^2 u$ 化为 $integral_0^1 e^(x^4 u^2)dif u$，用一致上下界夹逼。]

#pagebreak()
= 第 5 题　泰勒应用（20 分）
（1）求 $lim_(x -> 0) (integral_0^x (ln(1+t)-t+t^2/2)dif t)/x^4$（10 分）。
（2）用三阶泰勒多项式估计 $e^(0.1)$，并证明误差小于 $10^(-5)$（10 分，可使用 $e^(0.1)<1.2$）。

#answer[（1）分子导数为 $ln(1+x)-x+x^2/2=x^3/3+o(x^3)$。洛必达法则给极限 $lim (x^3/3+o(x^3))/(4x^3)=1/12$；分母导数在去心邻域非零。展开 6 分，极限 4 分。

（2）$P_3(0.1)=1+0.1+0.1^2/2+0.1^3/6=1.1051666667$。误差不超过 $1.2 dot 0.1^4/24=5 times 10^(-6)<10^(-5)$，并且余项为正。多项式及数值 5 分，余项估计 5 分。]

