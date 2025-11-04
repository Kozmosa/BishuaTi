#set page(
  paper: "a4",
  margin: (x: 2cm, top: 2.5cm, bottom: 2cm),
  header: [
    #set text(size: 16pt, font: "Noto Serif CJK SC", weight: "bold")
    #grid(
      columns: (1fr, 1fr),
      [第1章],
      align(right)[功和机械能]
    )
    #line(length: 100%, stroke: 0.5pt)
  ],
  footer: [
    #line(length: 100%, stroke: 0.5pt)
    #set text(size: 10.5pt, font: "Noto Serif CJK SC")
    #align(right)[
      努力不是为了给世界看的，而是为了去看世界。
      #h(0.5em)
      #box(fill: gray.lighten(70%), inset: 4pt, radius: 2pt)[
        #text(weight: "bold")[
          #context counter(page).display()
        ]
      ]
    ]
  ],
)

// 字体设置
#set text(font: ("Noto Serif CJK SC"), size: 10.5pt, lang: "zh")
#set par(justify: true, leading: 0.65em)

// 颜色定义
#let myblue = rgb("#1A4D99")

// 自定义命令
#let qsource(content) = [
  #set text(size: 9pt, style: "italic")
  #content
]

#let multichoice = text("（多选）")

#let sectiontitle(title) = {
  // 结束当前列
  colbreak()
  place(center, dy: -1em)[
    #set text(size: 14pt, fill: myblue)
    #title
    #v(2mm)
    #line(length: 30%, stroke: (paint: myblue, thickness: 1pt, dash: "dashed"))
  ]
  v(5mm)
}

#let blocktitle(title) = [
  #set text(size: 14pt, weight: "bold", fill: myblue, font: "Noto Sans CJK SC")
  #title
  #v(2mm)
]

#let qtype(title) = [
  #set text(size: 10.5pt, weight: "bold", fill: myblue, font: "Noto Sans CJK SC")
  #title
  #v(1mm)
]

// 主文档开始
#columns(2, gutter: 1cm)[
  #blocktitle[刷基础]
  
  #qtype[题型1 对功的理解]
  
  + #qsource[[山东济南一中2025高一上月考] #multichoice]\
    关于功，下列说法中正确的是（#h(2em)）
    + 作用在物体上的力越大，做的功就越多
    + 物体发生的位移越大，力做的功就越多
    + 功是标量，但有正负，表示做功的效果
    + 功是矢量，有大小和方向
  
  + #qsource[李白《行路难》诗云："欲渡黄河冰塞川，将登太行雪满山。"]\
    若某人（可视为质点）以恒定速率$v$登上高为$h$的山坡，在此过程中，人的（#h(2em)）
    + 重力势能不变
    + 动能不变
    + 机械能守恒
    + 合外力做功为 $m g h$
  
  + #qsource[[福建福宁古五校教学联合体2025高一下联考]]\
    如图所示，乒乓球以速度 $v$ 撞击球拍，与拍面成 $theta$ 角，并以相同速率 $v$ 反弹，角度仍为 $theta$。在碰撞瞬间，球拍对球的弹力做的功为（#h(2em)）
    + $m v^2 cos^2 theta$
    + $m v^2 sin^2 theta$
    + $m v^2$
    + 0
  
  + #qsource[[福建福宁古五校教学联合体2025高一下联考]]\
    如图所示，乒乓球以速度 $v$ 撞击球拍，与拍面成 $theta$ 角，并以相同速率 $v$ 反弹，角度仍为 $theta$。在碰撞瞬间，球拍对球的弹力做的功为（#h(2em)）
    + $m v^2 cos^2 theta$
    + $m v^2 sin^2 theta$
    + $m v^2$
    + 0
  
  + #qsource[[福建福宁古五校教学联合体2025高一下联考]]\
    如图所示，乒乓球以速度 $v$ 撞击球拍，与拍面成 $theta$ 角，并以相同速率 $v$ 反弹，角度仍为 $theta$。在碰撞瞬间，球拍对球的弹力做的功为（#h(2em)）
    + $m v^2 cos^2 theta$
    + $m v^2 sin^2 theta$
    + $m v^2$
    + 0
  
  #colbreak()
  
  #qtype[题型2 恒力做功的计算]
  
  + #qsource[[浙江杭州学军中学余杭学校2024高一下月考] #multichoice]\
    如图所示，小孩坐在"海豚椅"上，在电梯中从1楼匀速上升到3楼。在此过程中（#h(2em)）
    + 重力对小孩做正功
    + 支持力对小孩做正功
    + 合外力对小孩做功为零
    + 小孩的机械能不变
  
  + #qsource[[山东淄博2025高一上期中]]\
    如图，将四块质量均为 $m$、长度均为 $d$ 的相同砖块，从平铺状态（甲）变为叠放状态（乙），每块砖的重心在其中点。则人对砖块至少做的功为（#h(2em)）
    + $2m g d$
    + $4m g d$
    + $6m g d$
    + $8m g d$
  
  + #qsource[[四川遂宁中学2025高一下期中] (教材变式)]\
    一个质量为 $m=2 "kg"$ 的物体，在 $F=10 "N"$ 的水平拉力作用下，沿水平面移动了 $s=5 "m"$。已知物体与地面间的动摩擦因数 $mu=0.2$ ($g=10 "m/s"^2$)。则拉力 $F$ 做的功为（#h(2em)）
    + 10 J
    + 20 J
    + 30 J
    + 50 J
  
  + #qsource[[四川遂宁中学2025高一下期中] (教材变式)]\
    一个质量为 $m=2 "kg"$ 的物体，在 $F=10 "N"$ 的水平拉力作用下，沿水平面移动了 $s=5 "m"$。已知物体与地面间的动摩擦因数 $mu=0.2$ ($g=10 "m/s"^2$)。则拉力 $F$ 做的功为（#h(2em)）
    + 10 J
    + 20 J
    + 30 J
    + 50 J
]