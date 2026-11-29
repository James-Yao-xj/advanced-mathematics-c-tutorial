// GoodTypst · 阅读文稿模板（reading）
//
// 版式与样例 Lesson2.typ 完全一致：A4 单栏、纯黑白、ctyp 处理中英混排、
// 页眉一行灰线加居中课程名、页脚居中页码、一级标题自动编号。
//
// 只改下面 4 个变量，上面的样式不要动；正文怎么写见 prompts/reading.md。

#let doc-title = "高等数学 C · 定积分与泰勒应用"
#let doc-subtitle = "教师版 · 两小时课程"
#let doc-meta = "教材第五章与第三章 §6 · 120 分钟"
#let doc-running-header = "高等数学 C · 定积分与泰勒应用"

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
#let mark(body)=highlight(fill: rgb("#FFF09A"))[#strong(body)]
#let answer(body)=text(fill: rgb("#C00000"))[#body]
本课以教材为主，先复习定积分，再用泰勒公式处理极限、误差和积分近似。10 个环节共 120 分钟；45 分钟小测另行安排。

= 积分和与极限（10 分钟）
#text(size:9pt)[教材第五章 §1、§3；习题 5.3（22），p.217]

#mark[核心知识]

连续函数的等分积分和满足 

$ lim_(n -> infinity) 1/n sum_(k=1)^n f(k/n)=integral_0^1 f(t) dif t $

。先找步长 $1/n$，再找采样点 $k/n$；积分和的极限不是逐项取极限后相加。

*例 1*　求 $lim_(n -> infinity) sum_(k=1)^n 1/(n+k)$。

#answer[*解析与讲授要点*

将每项写为 $1/n dot 1/(1+k/n)$。函数 $1/(1+t)$ 在 $[0,1]$ 连续，故原极限为 $integral_0^1 1/(1+t) dif t=ln 2$。强调求和项数随 $n$ 变化，不能说每项趋于零所以和趋于零。
]
#pagebreak()
= 换元与区间对称（10 分钟）
#text(size:9pt)[教材第五章 §4；习题 5.4（20），p.227；例题自编]

#mark[核心知识]

对连续函数有 $integral_0^a f(x) dif x=integral_0^a f(a-x) dif x$。对称区间上奇函数积分为零、偶函数积分为两倍半区间积分。换元必须同时更换上下限。

*例 2*　先证明上述区间对称公式，再求 $I=integral_0^(pi/2) (sin x)/(sin x+cos x) dif x$。

#answer[*解析与讲授要点*

在一般公式中令 $t=a-x$，上下限由 $a$ 到 $0$，负号使其反转回 $0$ 到 $a$。本题令 $t=pi/2-x$，得 $I=integral_0^(pi/2) (cos t)/(sin t+cos t) dif t$。两式相加，$2I=integral_0^(pi/2)1 dif t=pi/2$，所以 $I=pi/4$。
]
#pagebreak()
= 根式与三角换元（15 分钟）
#text(size:9pt)[教材习题 5.4（1），p.226]

#mark[核心知识]

牛顿—莱布尼茨公式要求所用原函数在整个积分区间上适用：若 $F$ 为 $f$ 的原函数且 $f$ 连续，则 $integral_a^b f=F(b)-F(a)$。根式 $sqrt(1-x^2)$ 可令 $x=sin t$，在 $[0,1]$ 对应 $t in [0,pi/2]$。

*例 3*　求 $integral_0^1 x^2 sqrt(1-x^2) dif x$。

#answer[*解析与讲授要点*

令 $x=sin t$，$dif x=cos t dif t$，且区间上 $sqrt(1-x^2)=cos t$。原式为 $integral_0^(pi/2) sin^2 t cos^2 t dif t$。由 $sin^2 t cos^2 t=(1-cos(4t))/8$，积分等于 $pi/16$。漏掉微分中的余弦因子会导致错误。
]
#pagebreak()
= 分部积分与端点项（10 分钟）
#text(size:9pt)[教材习题 5.3（13），p.217]

#mark[核心知识]

定积分分部积分：

$ integral_a^b u v' dif x=[u v]_a^b-integral_a^b u'v dif x $

。通常将多项式或对数选作求导部分，将指数或三角函数选作积分部分。

*例 4*　求 $integral_0^(ln 2) x e^(-x) dif x$。

#answer[*解析与讲授要点*

取 $u=x$、$dif v=e^(-x)dif x$，则 $v=-e^(-x)$。原式 $=[-(x+1)e^(-x)]_0^(ln 2)=1-(1+ln 2)/2=(1-ln 2)/2$。结果为正，与被积函数非负相符。
]
#pagebreak()
= 变上限积分与链式法则（15 分钟）
#text(size:9pt)[教材习题 5.3（20），p.217；拓展自编]

#mark[核心知识]

若 $f$ 连续，$F(x)=integral_a^x f(t) dif t$，则 $F'(x)=f(x)$。一般地，

$ (integral_(u(x))^(v(x)) f(t) dif t)'=f(v(x))v'(x)-f(u(x))u'(x) $

。不必先求出原函数。

*例 5*　（1）求 $y=integral_0^sqrt(x) sin(t^2) dif t$ 的导数（$x>0$）。
（2）求 $H(x)=integral_x^(x^2) e^(t^2) dif t$ 的导数。

#answer[*解析与讲授要点*

（1）先对积分上限求导，再乘 $sqrt(x)$ 的导数，得 $y'=(sin x)/(2sqrt(x))$。

（2）取 $G(z)=integral_0^z e^(t^2)dif t$，则 $H=G(x^2)-G(x)$，因此 $H'=2x e^(x^4)-e^(x^2)$。下限项带负号。
]
#pagebreak()
= 比较估计与积分中值（10 分钟）
#text(size:9pt)[教材第五章 §2、§3；例题自编]

#mark[核心知识]

若 $m<=f<=M$ 且 $a<b$，则 $m(b-a)<=integral_a^b f<=M(b-a)$。连续函数还满足积分中值定理 $integral_a^b f=f(xi)(b-a)$。严格不等式需要函数在某段区间上确实严格，而不只是端点不同。

*例 6*　不求原函数，证明 $1/2<integral_0^1 1/(1+x^2) dif x<1$。

#answer[*解析与讲授要点*

在 $[0,1]$ 上 $1/2<=1/(1+x^2)<=1$，所以先得非严格界。由于在 $(0,1)$ 上两边均严格，且差函数连续、在内点为正，其积分严格为正，故两界均可取严格号。也可用反正切结果核验，但本题考查估计。
]
#pagebreak()
= 泰勒展开求极限（10 分钟）
#text(size:9pt)[教材第三章 §6；对应习题 3.6（5）的应用方式，题目自编]

#mark[核心知识]

当低阶项相消时，展开到首个未消失的阶数。常用 $e^x=1+x+x^2/2+x^3/6+o(x^3)$，$ln(1+x)=x-x^2/2+x^3/3+o(x^3)$。小 $o$ 余项适合求极限，不直接提供数值误差上界。

*例 7*　求 $lim_(x -> 0)(ln(1+x)-x+x^2/2)/x^3$。

#answer[*解析与讲授要点*

在零点附近 $1+x>0$。分子 $=x^3/3+o(x^3)$，除以 $x^3$ 得 $1/3+o(1)$，故极限为 $1/3$。只展开到二阶不足以确定结果。
]
#pagebreak()
= 近似计算与余项（10 分钟）
#text(size:9pt)[教材习题 3.6（7），p.153；同类题自编]

#mark[核心知识]

拉格朗日余项：$R_n(x)=(f^((n+1))(xi))/((n+1)!) x^(n+1)$，$xi$ 在 $0$ 与 $x$ 之间。若该区间上导数绝对值不超过 $M$，则 $abs(R_n)<=(M abs(x)^(n+1))/((n+1)!)$。先选精度，再选阶数。

*例 8*　用二阶泰勒多项式估计 $ln(1.1)$，并证明误差小于 $0.000334$。

#answer[*解析与讲授要点*

取 $x=0.1$，二阶近似为 $0.1-0.1^2/2=0.095$。因 $f'''(t)=2/(1+t)^3$，在 $[0,0.1]$ 不超过 $2$，故 $abs(R_2)<=2 dot 0.1^3/6=1/3000<0.000334$。且三阶导数为正，实际值大于该近似值。
]
#pagebreak()
= 泰勒公式证明不等式（10 分钟）
#text(size:9pt)[教材习题 3.2（12），p.127；用泰勒余项重证其中一部分]

#mark[核心知识]

泰勒公式不仅给近似，还能通过余项符号给出严格不等式。展开中心和阶数应使多项式恰好等于目标的比较式。

*例 9*　用泰勒公式证明：当 $x>0$ 时，$x-x^2/2<ln(1+x)<x$。

#answer[*解析与讲授要点*

一阶公式给 $ln(1+x)=x-x^2/(2(1+xi_1)^2)<x$。二阶公式给 $ln(1+x)=x-x^2/2+x^3/(3(1+xi_2)^3)>x-x^2/2$，其中 $0<xi_i<x$。两式结合即得。注意不是将一个渐近展开当作全局不等式。
]
#pagebreak()
= 综合：用泰勒近似定积分（20 分钟）
#text(size:9pt)[教材第三章 §6 与第五章 §3 综合应用；自编]

#mark[核心知识]

若函数在整个积分区间上满足统一误差界 $abs(f-P)<=E(x)$，则积分误差不超过 $integral E(x)dif x$。不能只凭一个固定点的余项或未经说明地逐项积分无穷级数。

*例 10*　用 $e^(-x^2) approx 1-x^2+x^4/2$ 估计 $J=integral_0^(1/2) e^(-x^2) dif x$，并给出误差上界。

#answer[*解析与讲授要点*

令 $u=x^2 in [0,1/4]$。对 $e^(-u)$ 作二阶泰勒展开，余项为 $-e^(-xi)u^3/6$，所以 $abs(R)<=x^6/6$。积分多项式得 $J_0=1/2-1/24+1/320=443/960 approx 0.4614583333$。误差不超过 $integral_0^(1/2) x^6/6 dif x=1/5376 approx 0.000186012$；余项非正，故 $J_0-1/5376<=J<=J_0$。
]

#text(size:9pt)[阅读来源：周建莹、张锦炎《高等数学（生化医农类，上）》；谢彦桐《定积分讲义》（2022.10，用户提供链接）仅作教学思路参考，未转载原稿。题目来源已逐项标注，自编题不作为历年真题。]
