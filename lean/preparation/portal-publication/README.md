# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Is the even-depth permuted brickwork moment positive semidefinite on four sites?

## Original statement

    Let $U$ be the unitary implemented by the depth-$d$ permuted brickwork random circuit on four sites of local dimension $q$. Write $\overline U$ for entrywise complex conjugation. Its vectorized second moment is
    
    $$M_{q,d}=\mathbb E\bigl[\overline U\otimes\overline U\otimes U\otimes U\bigr].$$
    
    Is $M_{q,d}$ positive semidefinite for every integer $q\ge 2$ and every even integer $d\ge 2$?

## Source or original work

    Daniel Belkin, James Allen, and Bryan K. Clark. Apparent Universal Behavior in 2nd Moments of Random Quantum Circuits. arXiv:2510.23726v2 (24 July 2026). Section Five, subsection Two, printed and PDF page twelve, poses the even-depth question for the general permuted brickwork architecture in the final sentence of its defining paragraph. The statement here specializes that question to four sites. The vectorized second moment is defined in Equation Three of Section Two, subsection One, on page two.

## Definitions and assumptions

    Label the sites $0,1,2,3$. In each layer the two pairs are one of the three perfect matchings $\{01,23\}$, $\{02,13\}$, or $\{03,12\}$, with $ij$ denoting the unordered pair $\{i,j\}$. Sample the length-$d$ matching list uniformly subject to the union of every two consecutive matchings being connected. On four sites this is equivalent to requiring that consecutive matchings be distinct.
    
    Conditionally on the matching list, sample all two-site gates independently from normalized Haar measure on $\mathrm U(q^2)$. Each gate acts on its assigned pair and as the identity on the other sites. The two gates in a layer act in parallel. If $L_i$ is the unitary of layer $i$, then $U=L_{d-1}\cdots L_0$. The expectation averages over both the matching list and the gates.

## Source attribution

Authors: Daniel Belkin, James Allen, Bryan K. Clark

Location: §5.2, PDF and printed p. 12, paragraph defining permuted brickwork, final sentence “It is unclear if the vectorization is PSD at even depths.” The second-moment vectorization is Eq. (3) in §2.1, p. 2.

Belkin, Allen, and Clark ask the even-depth question in §5.2. TrureTuring issue #13744 records the four-site formulation. The cited fixed Lean declaration proves that the four-site matrix fails to be positive semidefinite at every even depth d ≥ 2 and every local dimension q ≥ 2.

Previous manuscript commit: `68943cc05159056efe99c1fa1c31d389f9e82977`

## 中文题面

设 $U$ 是四站点、局部维数为 $q$、深度为 $d$ 的置换砖墙随机电路实现的酉算子。记 $\overline U$ 为逐项复共轭。二阶矩的向量化矩阵为

$$M_{q,d}=\mathbb E\bigl[\overline U\otimes\overline U\otimes U\otimes U\bigr].$$

对每个整数 $q\ge 2$ 和每个偶整数 $d\ge 2$，$M_{q,d}$ 是否均为半正定矩阵？

## 中文假设

将站点编号为 $0,1,2,3$。每层的两对站点来自三个完美匹配之一 $\{01,23\}$、$\{02,13\}$ 或 $\{03,12\}$，其中 $ij$ 表示无序对 $\{i,j\}$。在每两个相邻匹配的并图均连通的条件下，均匀抽取长度为 $d$ 的匹配序列。在四站点上，这等价于要求相邻匹配不同。

给定匹配序列，从 $\mathrm U(q^2)$ 上的归一化 Haar 测度独立抽取所有两站点酉门。每个门作用在指定的一对站点上，在其余站点上作恒等作用。同一层的两个门并行作用。若第 $i$ 层的酉算子为 $L_i$，则 $U=L_{d-1}\cdots L_0$。期望同时对匹配序列和酉门取平均。

## 中文来源说明

Daniel Belkin、James Allen 与 Bryan K. Clark，《Apparent Universal Behavior in 2nd Moments of Random Quantum Circuits》，arXiv:2510.23726v2（2026 年 7 月 24 日）。 第五节第二小节，印刷页和 PDF 均为第十二页，置换砖墙电路定义段的末句提出一般架构下的偶数深度问题。本题取该问题的四站点特例。向量化二阶矩的定义见第二节第一小节第二页的第三式。
