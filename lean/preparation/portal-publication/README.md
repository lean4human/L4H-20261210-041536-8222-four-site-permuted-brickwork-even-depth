# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Is the second moment of permuted brickwork positive semidefinite at even depth?

## Original statement

    Let $U$ be the unitary of the permuted brickwork random circuit described below. Write $\overline U$ for entrywise complex conjugation and set
    
    $$M_{n,q,d}=\operatorname{vec}(\Phi)=\mathbb E\bigl[\overline U\otimes\overline U\otimes U\otimes U\bigr].$$
    
    For every even number of sites $n\ge 4$, every integer local dimension $q\ge 2$, and every even circuit depth $d\ge 2$, is $M_{n,q,d}$ positive semidefinite?

## Source or original work

    Daniel Belkin, James Allen, and Bryan K. Clark. Apparent Universal Behavior in 2nd Moments of Random Quantum Circuits. arXiv:2510.23726v2, 24 July 2026. Section Five, subsection Two, page twelve, ends its definition of permuted brickwork with the even-depth question. Section Two, subsection One, Equation Three on page two defines the vectorized second moment.

## Definitions and assumptions

    The sites are $0,\ldots,n-1$, each with Hilbert space $\mathbb C^q$. A layer is a perfect matching of all sites. Initially sample the matching uniformly. Given the current matching, sample the next one uniformly from those whose union with the current matching is connected on all $n$ sites. This applies to each consecutive pair in the time sequence, with no final-to-initial condition and no fixed site ordering for the matching edges. The expectation over matching sequences is equivalently uniform over all such admissible words.
    
    Conditional on the matching sequence, draw the gates for all matched pairs and all layers independently from normalized Haar measure on $\mathrm U(q^2)$. Each gate acts on its two sites and as the identity elsewhere. Gates in a layer act in parallel. If $L_i$ is the unitary of layer $i$, use $U=L_{d-1}\cdots L_0$. The expectation includes the matching draws and the gate draws. The matrix is of size $q^{4n}\times q^{4n}$.

## Source attribution

Authors: Daniel Belkin, James Allen, Bryan K. Clark

Location: Section Five, subsection Two, printed and PDF page twelve, final sentence of the paragraph defining permuted brickwork. The vectorized second moment is Equation Three in Section Two, subsection One, on page two.

Belkin, Allen, and Clark posed the question for the general architecture. TrureTuring issue 13744 and the fixed result by TrureTuring contributors give a four-site counterexample with local dimension two and depth two. This is an instance of the general ensemble.

Previous manuscript commit: `d03ba88ff24974f67540c30b2b235368325e4ddb`

## 中文题名

置换砖墙随机电路在偶数深度的二阶矩是否半正定？

## 中文题面

设 $U$ 是下述置换砖墙随机电路实现的酉算子，记 $\overline U$ 为逐项复共轭。定义向量化二阶矩

$$M_{n,q,d}=\operatorname{vec}(\Phi)=\mathbb E\bigl[\overline U\otimes\overline U\otimes U\otimes U\bigr].$$

对每个偶数站点数 $n\ge 4$、每个整数局部维数 $q\ge 2$ 和每个偶数深度 $d\ge 2$，矩阵 $M_{n,q,d}$ 是否均为半正定？

## 中文假设

站点编号为 $0,\ldots,n-1$，每个站点的局部希尔伯特空间为 $\mathbb C^q$。每层是覆盖所有站点的完美匹配。首层均匀抽取。给定当前层，从与它的并图在全部 $n$ 个站点上连通的匹配中均匀抽取下一层。该条件施加于时间序列中的每对相邻层，首末层之间无额外条件，匹配边也不受固定站点顺序限制。这等价于在全部合格匹配序列上均匀取样。

给定匹配序列，从 $\mathrm U(q^2)$ 上的归一化 Haar 测度独立抽取各层每条匹配边上的酉门。每个门作用于匹配的两个站点，在其余站点上作恒等作用。同一层的门并行施加。记第 $i$ 层的酉算子为 $L_i$，取 $U=L_{d-1}\cdots L_0$。期望同时对匹配序列和酉门取平均。矩阵尺寸为 $q^{4n}\times q^{4n}$。

## 中文来源说明

Daniel Belkin、James Allen 与 Bryan K. Clark，《Apparent Universal Behavior in 2nd Moments of Random Quantum Circuits》，arXiv:2510.23726v2，二〇二六年七月二十四日。第五节第二小节第十二页在定义置换砖墙电路的段落末尾提出偶数深度问题。向量化二阶矩定义见第二节第一小节第二页第三式。

## Mathematical value

The paper's Theorem One on optimal experiments assumes positive semidefiniteness of the vectorized second moment. The question tests how broadly that hypothesis applies to permuted brickwork.

## 中文价值说明

论文关于最优实验的定理一以向量化二阶矩的半正定性为假设之一。这个问题检验该假设对置换砖墙随机电路的适用范围。
