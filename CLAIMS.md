# 论文、定理与核验对照

[中文论文](PAPER.md) · [主声明与传递公理](verification/statements.txt) · [完整编译与重放](verification/check.txt) · [继承清单](verification/upstream.tsv)

每个表项链接到对应 Lean 声明的起始行。新命名空间为 Rainbow.Substitution。Exact 使用 d 表示指数 1+1/d 的分母，HasPower 直接取实指数。二者均把所有正整数 k 的最小起点性质与最终的常数界放在同一个命题中。start 的无起点默认值不会被当成一个阈值。

| 论文 | 首先阅读的主声明 | 需要核对的量词或边界 |
|---|---|---|
| 定理 1 | [classify](Rainbow/Frame100.lean#L105) [oddCase](Rainbow/Frame100.lean#L58) [evenCase](Rainbow/Frame100.lean#L44) | 固定森林，D 闭合，r 至少二。偶数档的一般冲突形式允许 r 等于一 |
| 定理 2 | [combine](Rainbow/Compose100.lean#L126) [Frame.splice](Rainbow/Compose100.lean#L80) | 在最终编号下检查各片。拼接仍需检查合成图的结构，不交并方可直接相加 |
| 定理 3 | [upper](Rainbow/Convex100.lean#L142) [ripple](Rainbow/Convex100.lean#L84) [blockade](Rainbow/Frame100.lean#L25) | 对每份配额存在一次实现，冲突对一般目标足够 |
| 定理 4 | [supplyVector](Rainbow/Supply100.lean#L124) [tailRoot](Rainbow/Supply100.lean#L69) [simultaneous](Rainbow/Supply100.lean#L111) | 配额先于实现选定，禁表可以之后选择 |
| 定理 5 | [sharp](Rainbow/Sharp100.lean#L57) [integralRates](Rainbow/Sharp100.lean#L35) [populationBound](Rainbow/Capacity100.lean#L58) | 同一 x 和宿主阶数，所有层同时成立。上界要求至少一个禁色预算 |
| 定理 6 | [pathLaw](Rainbow/Ports100.lean#L50) [successor](Rainbow/Exponent100.lean#L64) [interpolate](Rainbow/Separation100.lean#L26) [smallExample](Rainbow/Separation100.lean#L39) [strict](Rainbow/Strict100.lean#L109) | q 至少三时原层无边，证书使用路径两端。没有最小点数主张 |
| 定理 7 | [chainIn](Rainbow/Ports100.lean#L110) [armBack](Rainbow/Ports100.lean#L134) [intersections](Rainbow/Ports100.lean#L97) [moveRoot](Rainbow/Separation100.lean#L49) [noFiniteTags](Rainbow/Separation100.lean#L56) | 每个标签上限可先选定一条固定输入链，再对所有标签函数取两个位置 |
| 第 8 节 | [denominator](Rainbow/Exponent100.lean#L34) [excluded](Rainbow/Exponent100.lean#L47) | 排除范围限于森林证书 |

## 输入语义和关键继承引理

* [Graph.Copy 和 Universal](Rainbow/Graph.lean) 及 [mass](Rainbow/Basic.lean) 规定非诱导副本、全局异色和每份精确配额。[Start 和 start](Rainbow/Law92.lean) 表示最小起点。
* [Profile](Rainbow/Target96.lean) 规定图的真实顶点、关联边与私有点编号。[Twin.survive](Rainbow/Target96.lean) 给出初始保护。[PruneRank.upper](Rainbow/Upper92.lean) 给奇数档上界，[even_lower](Rainbow/Laws96.lean) 给森林底图的偶数档下界。
* [Run、Clear 和 Supply](Rainbow/Run.lean) 包含顶点与颜色禁表。[makeBoard](Rainbow/Board92.lean)、[crowd](Rainbow/Count92.lean)、[Group.link](Rainbow/Bridge92.lean)、[stocks](Rainbow/Round92.lean) 给出第 4 节的计数输入。[retained](Rainbow/Forest96.lean) 保证浅层删点后非空。
* [payments](Rainbow/Batches.lean)、[build](Rainbow/Layers.lean) 和 [squarePlan](Rainbow/Square96.lean) 使有序实现的行预算精确吻合。[Geometry96](Rainbow/Geometry96.lean) 给路径底图的连通性与退化度。

## 新模块逐项索引

### Convex100

有序内点的最大编号、三角形分层及普通边的递归闭合。

[Supported](Rainbow/Convex100.lean#L12) · [Fork](Rainbow/Convex100.lean#L16) · [level](Rainbow/Convex100.lean#L19) · [unfold_level](Rainbow/Convex100.lean#L23) · [isHub](Rainbow/Convex100.lean#L26) · [ofDeep](Rainbow/Convex100.lean#L33) · [close](Rainbow/Convex100.lean#L44) · [Conflict](Rainbow/Convex100.lean#L55) · [OrderedSquare](Rainbow/Convex100.lean#L58) · [ordered](Rainbow/Convex100.lean#L64) · [ripple](Rainbow/Convex100.lean#L84) · [upper](Rainbow/Convex100.lean#L142)

### Supply100

同一份有序配额在删点后的剩余质量和每个深度的可用根数。

[tail_mass](Rainbow/Supply100.lean#L13) · [population](Rainbow/Supply100.lean#L39) · [tailRoot](Rainbow/Supply100.lean#L69) · [scale](Rainbow/Supply100.lean#L105) · [Reservoirs](Rainbow/Supply100.lean#L107) · [simultaneous](Rainbow/Supply100.lean#L111) · [supplyVector](Rainbow/Supply100.lean#L124)

### Attach100

各臂可以有不同供应长度，共享指定根，保留跨臂及跨底边的全部禁色。

[varied](Rainbow/Attach100.lean#L12) · [attach](Rainbow/Attach100.lean#L69)

### Mixed100

先嵌入深层分量，再添加浅层叶子或孤点。基图允许多个分量。

[Closed](Rainbow/Mixed100.lean#L13) · [Fit](Rainbow/Mixed100.lean#L16) · [insertOne](Rainbow/Mixed100.lean#L21) · [mixed](Rainbow/Mixed100.lean#L68) · [height](Rainbow/Mixed100.lean#L118) · [rounds](Rainbow/Mixed100.lean#L119) · [amount](Rainbow/Mixed100.lean#L120) · [assemble](Rainbow/Mixed100.lean#L122)

### Frame100

同一最小起点的双侧界、所有正整数色数的存在性以及比值极限。

[Frame](Rainbow/Frame100.lean#L12) · [Frame.bounded](Rainbow/Frame100.lean#L20) · [blockade](Rainbow/Frame100.lean#L25) · [evenCase](Rainbow/Frame100.lean#L44) · [oddCase](Rainbow/Frame100.lean#L58) · [power](Rainbow/Frame100.lean#L74) · [Exact](Rainbow/Frame100.lean#L76) · [exactOf](Rainbow/Frame100.lean#L81) · [evenExact](Rainbow/Frame100.lean#L96) · [classify](Rainbow/Frame100.lean#L105) · [Exact.ratio](Rainbow/Frame100.lean#L119)

### Compose100

不交并的状态合成以及等深片在明确边界条件下的拼接。

[Silent](Rainbow/Compose100.lean#L10) · [Apart](Rainbow/Compose100.lean#L13) · [Apart.sub](Rainbow/Compose100.lean#L16) · [Apart.side](Rainbow/Compose100.lean#L19) · [Apart.none](Rainbow/Compose100.lean#L27) · [Apart.few](Rainbow/Compose100.lean#L35) · [larger](Rainbow/Compose100.lean#L60) · [Frame.light](Rainbow/Compose100.lean#L66) · [Frame.liftHeld](Rainbow/Compose100.lean#L70) · [Frame.splice](Rainbow/Compose100.lean#L80) · [Frame.equal](Rainbow/Compose100.lean#L100) · [Frame.dominates](Rainbow/Compose100.lean#L112) · [combine](Rainbow/Compose100.lean#L126)

### Ports100

路径底图及两份输入共根的坐标模型，含单射、边的双向对应和交点。

[EndPoint](Rainbow/Ports100.lean#L11) · [bundle](Rainbow/Ports100.lean#L15) · [twins](Rainbow/Ports100.lean#L21) · [full](Rainbow/Ports100.lean#L27) · [pathFrame](Rainbow/Ports100.lean#L33) · [pathLaw](Rainbow/Ports100.lean#L50) · [port](Rainbow/Ports100.lean#L67) · [leftArm](Rainbow/Ports100.lean#L71) · [atRoot](Rainbow/Ports100.lean#L76) · [rightArm](Rainbow/Ports100.lean#L80) · [portCoord](Rainbow/Ports100.lean#L87) · [intersections](Rainbow/Ports100.lean#L97) · [lengths](Rainbow/Ports100.lean#L105) · [chainIn](Rainbow/Ports100.lean#L110) · [armBack](Rainbow/Ports100.lean#L134)

### Strict100

旧末层没有任何诱导边的证书。新冲突在同一目标上成立。

[privateSide](Rainbow/Strict100.lean#L11) · [privateHub](Rainbow/Strict100.lean#L23) · [privateDepth](Rainbow/Strict100.lean#L41) · [owner](Rainbow/Strict100.lean#L61) · [noBaseTriangle](Rainbow/Strict100.lean#L68) · [terminalOnly](Rainbow/Strict100.lean#L82) · [strict](Rainbow/Strict100.lean#L109)

### Separation100

23 点例子、相邻奇分母间的严格夹逼以及固定标签数量的障碍。

[value](Rainbow/Separation100.lean#L9) · [oddPath](Rainbow/Separation100.lean#L12) · [evenPath](Rainbow/Separation100.lean#L16) · [subdivide](Rainbow/Separation100.lean#L21) · [interpolate](Rainbow/Separation100.lean#L26) · [smallExample](Rainbow/Separation100.lean#L39) · [moveRoot](Rainbow/Separation100.lean#L49) · [noFiniteTags](Rainbow/Separation100.lean#L56)

### Exponent100

指数唯一性、桥替换的分式公式及对 13/11 的局部排除。

[HasPower](Rainbow/Exponent100.lean#L12) · [HasPower.le](Rainbow/Exponent100.lean#L17) · [Exact.unique](Rainbow/Exponent100.lean#L30) · [denominator](Rainbow/Exponent100.lean#L34) · [excluded](Rainbow/Exponent100.lean#L47) · [reciprocalStep](Rainbow/Exponent100.lean#L55) · [successor](Rainbow/Exponent100.lean#L64)

### Capacity100

禁去一个行色后沿实际松链追踪切口，空单色块的实现。

[payFirst](Rainbow/Capacity100.lean#L13) · [nextJoint](Rainbow/Capacity100.lean#L22) · [runWidth](Rainbow/Capacity100.lean#L36) · [populationBound](Rainbow/Capacity100.lean#L58) · [emptySquare](Rainbow/Capacity100.lean#L76)

### Widths100

选择整数宽度序列以同时限制所有层的根数。

[steps](Rainbow/Widths100.lean#L10) · [divisor](Rainbow/Widths100.lean#L56) · [factor](Rainbow/Widths100.lean#L57) · [schedule](Rainbow/Widths100.lean#L59)

### Sharp100

选择同一宿主规模，明确两方向的量词与整数幂界。

[bracket](Rainbow/Sharp100.lean#L10) · [integralRates](Rainbow/Sharp100.lean#L35) · [factorPos](Rainbow/Sharp100.lean#L54) · [sharp](Rainbow/Sharp100.lean#L57)
