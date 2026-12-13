# 查新、最接近的先例及贡献边界

检索与复查日期为 2026 年 12 月 13 日。文献时间采用预印本首次提交、讲义署期或所列出版日期。项目链接固定到实际查阅的提交。证明完成后又按具体结论、同义术语及代码路径复查了一轮。

## 判断

在能核查到的材料中，没有找到以下整组结果的外部先例：森林底图的异深判据、每轮经普通边传递的上界、原末层无边时仍得到严格的中间阶、同一尺度上全部避禁根数的匹配界，以及把同一条链换根后放入固定带桥构造得到的任意多档分离。最接近的输入来自同系列，尤其是松链秩、异深共心臂、等深双臂底图及删点代价。**查新不能证明全球首创。** 没有确认首次形式化，也没有外部同行评审。

## 问题的公开记录

| 日期与原始来源 | 量词、方法或边界 |
|---|---|
| 2019-03-11，Gyárfás、Pálvölgyi、Patkós、Wales，[Distribution of colors in Gallai colorings](https://arxiv.org/abs/1903.04380) | 规定各色边数并避开彩虹三角形的起点问题 |
| 2019-10-30，Feffer、Fu、Yan，[Remarks on the distribution of colors in Gallai colorings](https://arxiv.org/abs/1910.13623) | 改进三角形的上下界，分组配额与逐步分解已有前身 |
| 2023-03-19，Yan，[Realising every colour distribution sequence with a Gallai colouring](https://arxiv.org/abs/2303.10748) | 三角形问题，2023-09-12 撤回。不作另一份独立解答 |
| 署期 2023-05-19，Yan，[Warwick 讲义](https://warwick.ac.uk/fac/sci/maths/people/staff/yan/distribution_of_colours_in_rainbow_h-free_colourings.pdf#page=31) | 含连通图版本和退化度二的量级问题。讲义日期不能确定首次上线日期 |
| 2023-09-11，Wu、Yan，[arXiv 记录](https://arxiv.org/abs/2309.05606)及[原文前 3 页](https://arxiv.org/pdf/2309.05606v1#page=2) | 定义 1.3、引理 1.4、问题 1.5、定理 1.7 至 1.9。任意固定简单图，所有充分大的宿主阶数，每个合法的有序非负整数向量，要求存在一次规避实现。允许额外边。原稿给出退化度二的通界，没有列出本次的桥替换运算或指定 13/11 的问题 |
| 同一原稿，[定理 2.1 和引理 2.2](https://arxiv.org/pdf/2309.05606v1#page=3) | 控制最大色类后强迫彩虹树的定性机制已有。本文混合嵌入另需先预留一组深根，再从浅根中选森林，且同一份配额在所有实现里供应两层 |

## 同系列逐项交叉检查

以下均为 QingCaiA 的公开研究代码，按本系列 2026 年 12 月 13 日的固定版本核对。上游之间存在代码和方法继承，不能把多个仓库当成多份独立佐证。

| 先例 | 实际覆盖和本文差别 |
|---|---|
| [小型 2-树，154a10f](https://github.com/QingCaiA/rainbow-triangle-trees/tree/154a10f63f0315b2ee85d79184d6afc6b8335e7e) 与 [反馈点对，da04857](https://github.com/QingCaiA/rainbow-root-overlap/tree/da04857c49db212504abdcb1f524e3041d933ca9) | 前者给宝石图及小阶分类，后者有高密度下的线性判据与反馈对必要条件。与本问题同属精确配额，不能由题名中的 tree、root 推断结论相同 |
| [带标记的一次细分，1dbd70a](https://github.com/QingCaiA/rainbow-interface-stability/tree/1dbd70a7e80ab86d42fc76e1207bafc56f634d1d) | 图中装配位置能改变增长阶已有反例，重边数和二染色假设下得到 $4/3$ 判据。本文不把位置敏感性本身列为新发现 |
| [松链递归，8c17040](https://github.com/QingCaiA/rainbow-chain-recursion/tree/8c1704040448424f5b90110119cc6fc97934f4d6) 与 [松链秩，ba40547](https://github.com/QingCaiA/rainbow-triangle-ranks/tree/ba405479f99763a5127a010591df27fe6e59de1a) | 历次支付、前缀、三角形剪枝、松链成对精确阶、无穷谱、部分不交并及强制点核已知。本文直接用奇数档上界、秩、行计数、跨组和构造引理。将普通邻接的封闭步骤插入每轮，保留有序内点的最大编号条件。末层没有一条边时仍能得到偶数档的明确例子见 strict |
| [删点代价，d378cb3](https://github.com/QingCaiA/rainbow-chain-powers/tree/d378cb33c6f7399b12588b2a2a6b40470295a789) | 核对 [intervalLaw](https://github.com/QingCaiA/rainbow-chain-powers/blob/d378cb33c6f7399b12588b2a2a6b40470295a789/Rainbow/Interval.lean)、[populations](https://github.com/QingCaiA/rainbow-chain-powers/blob/d378cb33c6f7399b12588b2a2a6b40470295a789/Rainbow/Populations.lean)。其偶链删点次数在交叠尺度上与本次根数同阶。删点后存在一条链，不能直接指定根在任意点色禁表下都能重新接臂。本文允许任意固定禁表预算，所有深度用一份配额，反向在一种实现中同时限制所有深度。原删点结果覆盖更大的宿主区间，本文没有替代该区间结论 |
| [所有分母，084253e](https://github.com/QingCaiA/rainbow-quota-spectrum/tree/084253e8b56743a79bafb16fb6e4661e3f1553e7) | 27 点 $7/6$ 及所有 $1+1/d$、$d\ge4$ 已知。其 [unequal](https://github.com/QingCaiA/rainbow-quota-spectrum/blob/084253e8b56743a79bafb16fb6e4661e3f1553e7/Rainbow/Certificate96.lean) 已允许其他点挂短臂，要求至少两条底边各自的端点都挂满长双臂。更一般的 certified 要求末层诱导边至少两条。本文对所有 $q\ge3$ 的路径实例证明该末层零边。偶数档下界直接继承。奇数档的新范围允许任意多条较浅分量的底边 |
| [三角形蜘蛛，678653d](https://github.com/QingCaiA/rainbow-triangle-spiders/tree/678653d24612ed3ae6846d688324ea251b1e14f8) | 共心松链由最长两臂决定，同一类分量的不交并也有特定条件下的分类。若只把两份同一条链在一个指定关节点粘在一起，任意多种输出的现象已经能从既有双臂或蜘蛛定理推出。因此有限标签的抽象否定不单列为优先权主张。本文在有多根和普通桥的具体替换中证明它，分母为偶数，且证实旧末层无边 |
| [配额峰值，facb23e](https://github.com/QingCaiA/rainbow-peak-law/tree/facb23e99710fc2aec32c8742d71292f1a81d137) | 核对 criticalPeak 与 lossIff 的集中度、单项上限、短链对数和参数范围。控制一种颜色或一批标签承担的配额，与在同一染色中同时控制不同长度的可用根数是不同量词。本文没有给对数修正的一般分类 |
| [多环仙人掌，6e25c99](https://github.com/QingCaiA/rainbow-cactus-order/tree/6e25c994b5a5d3b9dc554a45c0556e3dd7b4a233) 与 [两边路径上的双花束，ca5cbb7](https://github.com/QingCaiA/rainbow-cycle-corridors/blob/ca5cbb778cd7c2cc741b6fe204103fc8d966ec11/Rainbow/Bridge.lean#L66) | 路径长度和细分影响阈值已有先例。前者含单桥、长度至少三的连接和带花束的长细分森林，后者处理距离二的双花束。在本文的替换中两端的长臂本身是多片松链，且每个新内点都另挂两片。本文的分式定理不覆盖无挂片的简单细分 |
| [三角仙人掌，64713c7](https://github.com/QingCaiA/rainbow-triangle-cacti/blob/64713c7310af5c224dc0f004bb38c34ccc3f6161/Rainbow/Results102.lean) | 完成核验后补查的同期公开版本。其 separation 证明旧的标号删叶序列完全相同仍可分出线性和超线性，使用三角形局部挂片重数。本文的 strict 证明一个具体末层在整族图中没有诱导边，新判据则在普通桥上产生冲突。两项工作都显示单看旧删叶信息有局限，本文不主张发现这一现象的优先权 |

## 哪些是推论

* 分式 $2-1/\alpha$ 是分母加一的恒等式。价值在于指定的图操作确实使两侧阈值跨过这一步，且中间可以有任意多个只挂短臂的点。若把两边全部挂满长臂，分式和变化已可从前作推出。
* 23 点是新判据的一个小例子。没有做全部 22 点以下图的最小性证明。夹逼极限来自幂次比较，13/11 的排除来自指数唯一性和整数分母，只在给定证书类内有效。
* 不交并的截断加法是森林分类的推论。异深分量共享一份困难向量是需要证明的部分。单独对各分量取各自的困难向量并不能保证它们在一个完全图中同时全局异色。
* 根数下界沿用首失败秩与行群冲突。增量是根据允许的删点规模舍弃开头若干色组，再将剩余组同时用于所有目标深度。上界沿用整笔支付，新增禁去根行色后沿割口单向前进的计数以及匹配全部深度的参数选择。这里只证明某组宿主阶数上的同时最优性。

## 相邻方法和公开代码

* [Böttcher、Kohayakawa、Procacci，2010-07-21](https://arxiv.org/abs/1007.3767)研究有界色重数下的彩虹嵌入。[Lo 和 Williams，2024-08-20](https://arxiv.org/abs/2408.10651)研究颜色度条件下的三角形铺砌。逐色配额允许非常大的色类，并且不预设所有顶点的大颜色度。
* [Jansen 与 Wulms 的替换等价类计数，期刊版 2020-05-15](https://research.tue.nl/en/publications/lower-bounds-for-protrusion-replacement-by-counting-equivalence-c-3/)提供带边界图替换和状态数量的先例。本文的标签命题是对固定构造和阈值比值的直接鸽巢推论，未建立关于一般算法复杂度或任意上下文的结论。
* [Cao、Lu、Zhang，2026-08-05](https://arxiv.org/abs/2608.04845)研究随机图规避染色计数与熵。计数的增长不能直接保证每一份配额都有实现。
* [Google DeepMind 的 formal-papers-2023 固定版](https://github.com/google-deepmind/formal-papers-2023/tree/07aeb63067d9f2b6e2e31b0f56f66747f4ec7bfc/arxiv/2309.05606/Papers/arxiv_2309_05606) 所查提交日期为 2026-12-10。已查看 Defs、DegeneracyTwo、Trees，存在原问题定义、退化度二上界和树嵌入等 Lean 先例。未复制其代码。本文使用的直接上游及改写范围见 [NOTICE](NOTICE.md)。没有证据把本次结果称为该领域的首次形式化。

## 检索轨迹和局限

通过题名、作者、编号、原稿引用、数学文献检索和英文及中文通用检索交叉检查。组合使用 colour/color distribution sequence、prescribed edge multiplicities、class sizes、rainbow H-free、Gallai、2-degenerate、g(H,k)、quota、rooted substitution、gluing、finite index、triangle chains、cactus、bridge、root supply、deletion、packing、7/6 和 13/11 等词。证明后再次按桥路径合成、根数、有限标签和实指数排除核对。

[OpenAlex W4386655748](https://openalex.org/W4386655748) 的引用计数和[前向列表](https://api.openalex.org/works?filter=cites:W4386655748)均返回零。Semantic Scholar 接口返回 HTTP 429。未能完整覆盖期刊版本、未索引预印本、学位论文及付费引文库。GitHub 代码目录在一般网页抓取中有不足，改用官方接口、固定文件和本地对应提交。GitHub 仓库检索使用 rainbow、quota、triangle、colour distribution 及 Lean 语言限制。部分结果仅仅在其他语境中使用 quota 一词。仓库元数据和 README 检索不能代替全站代码搜索，也不能排除不同语言和术语下的独立成果。
