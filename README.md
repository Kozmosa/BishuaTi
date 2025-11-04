# BishuaTi
LaTeX and Typst implementation for BishuaTi Problem Set which are widely adopted as homework in Senior High School.

# 试卷排版格式要求

## 基础设置
- 纸张：A4
- 页边距：左右2cm，上2.5cm，下2cm
- 字体：Noto Serif CJK SC（中文衬线字体）
- 字号：10.5pt（正文基准字号）
- 双栏布局，栏间距1cm

## 行距要求
1. **基础行距**：1.5倍基准行距（leading: 1.0em，相当于10.5pt × 1.5）
2. **复杂数学公式行距**：2倍基准行距（leading: 1.3em）
   - 适用于包含以下元素的行：
     - 极限符号 `lim`
     - 积分符号 `integral`
     - 分式 `frac()`
     - 根式 `sqrt()`
     - 复杂指数
     - 分段函数 `cases()`
     - 其他高度较大的数学结构
3. **实现方式**：将包含复杂公式的段落用 `math-line[]` 函数包裹

## 填空题格式
1. **下划线样式**：
   - 使用底部描边的box实现真正的下划线（非居中线）
   - 实现代码：
     ```typst
     #let blank(width) = box(
       width: width,
       stroke: (bottom: 0.5pt + black),
       inset: (bottom: 2pt),
       outset: (bottom: -2pt)
     )[#h(width)]
     ```
2. **行距**：所有填空题都应用2倍行距（使用 `math-line[]`）
3. **题目间距**：每道填空题后添加 `#v(5mm)` 垂直间距

## 解答题格式
1. **答题空间**：每道解答题至少占据页面一半高度的空白空间
   - 标准题目：每题后添加 `#v(8cm)` 固定高度
   - 一栏最多容纳2道解答题
2. **压轴题特殊处理**：
   - 难度较大的压轴题应单独占据一栏
   - 在题目前使用 `#colbreak()` 强制换栏
   - 使用 `#v(1fr)` 弹性空间填充剩余空间
3. **行距**：所有包含复杂数学公式的解答题都应用2倍行距

## 分栏控制
- 关键位置使用 `#colbreak()` 强制换栏，避免题目过度拥挤
- 确保题目分布合理，不在同一页挤入过多题目

## 数学公式显示
- 复杂公式使用 `display()` 模式，确保以展示模式渲染
- 为公式预留充足的垂直空间，避免公式重叠或拥挤

## 样式定义
- 标题颜色：`#let myblue = rgb("#1A4D99")`
- 区块标题：14pt，加粗，使用 Noto Sans CJK SC
- 试题编号：正常字重

## 注意事项
- 只保留题目，删除所有答案和解析
- 为解答题留出充足的答题空间
- 保持整体排版的美观性和可读性