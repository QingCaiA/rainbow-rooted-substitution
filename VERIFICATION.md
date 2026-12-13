# 复核说明

## 重新编译和重放

使用 [lean-toolchain](lean-toolchain) 中的 Lean 4.19.0，构建提交前缀 6caaee842e94。核验时使用 Python 3.12.14、Git 和 [Lake 清单](lake-manifest.json) 锁定的九个包，在各包原有的构建产物上重新编译本项目。包名单和许可见 [NOTICE](NOTICE.md)。

已有同版依赖时，参数指向包含 mathlib、batteries 等九个包的上级目录。目录需保留各包的 Git 元数据和构建产物。

~~~sh
python verify.py --packages /path/to/packages
python check_records.py
python examples.py --path 3 2 0
~~~

新环境在安装固定 Lean 后，可先准备 Lake 的依赖缓存。

~~~sh
lake exe cache get
python verify.py
~~~

verify.py 默认不改动记录，添加 --record 时仅在全部成功之后才写入 verification/check.txt。输出路径中的 $BUILD 是空的临时构建目录的代称。可选参数 --await-final 允许在同一进程内先构建锁定的上游模块，等待本地信号文件出现，再核实这批文件与关键配置的摘要后继续。复核时省略这个参数即可，编译顺序和全部检查相同。

### 如何判断通过

1. [verify.py](verify.py) 核实 Lean 版本、依赖提交与已跟踪文件状态，检查禁用的证明占位、外算信任入口等。编译只在新建的空目录和固定外部包路径中查找模块。所有项目模块逐个单线程编译，警告视为错误。完整清单应含 139 个固定来源模块、13 个本次模块和一个总入口。
2. [Audit.lean](Audit.lean) 打印关键定义及 673 条具名公开证明的类型和公理。[节选](verification/statements.txt)逐条收录新增的 79 条。再从每个项目模块枚举全部声明，检查传递公理的并集。接受范围为 propext、Quot.sound、Classical.choice。生成的辅助声明同样在检查范围内。
3. [Replay.lean](Replay.lean) 收集全部项目声明，拒收项目公理、不安全或部分声明。再单独导入项目以外的直接依赖，要求基础环境不含项目模块和待重放名称，调用 Lean 内核重放并确认每项存在。使用同一版本 Lean 的内核，未采用另一套独立证明器。
4. [完整日志](verification/check.txt)记录 3,038 个条目、3,035 个不同声明，其中定理声明 2,456 个。三个重复的自动生成定理分别是 Rainbow.links.eq_1、Rainbow.verts.eq_1 和 Rainbow.Cuts.spend.eq_1。重放前检查层级参数、类型、证明项和相互递归名称表相同。没有按文件名跳过任何模块。收尾检查 159 项输入的 SHA-256，成功标志是 PASS all checks。
5. [check_records.py](check_records.py) 离线检查日志与当前文件、上游清单、逐项声明摘录及实验记录的一致性。此步骤只检查记录，数学验收以第 1 至 4 步为准。

### 检查过程中发现的问题

开发前用一个定义和一个小引理试运行了同一套传递公理检查和重放程序。初次全库检查曾拒绝端点判定程序的编译辅助声明，原因是它依赖未获准的 lcProof。已将该判定实例标为 noncomputable，保留命题、判定证明和核验标准。最终版本从空目录重新编译。23 点例子的计数由 Lean 内核直接归约。没有让 Lean 信任实验脚本返回的值。

## 结构实验

[examples.py](examples.py) 只使用 Python 标准库。每片添加两个私有点，重建图的邻接集，再实际枚举三角形以确定强制点。分别运行原来的三角形删叶检验与每轮加入普通边支撑的检验。脚本的参数依次是底路径点数 q、长臂长度 r、较短臂长度 t。

~~~sh
python examples.py
python examples.py --path 2 2 0
python examples.py --path 3 2 0
python examples.py --path 8 2 0
python examples.py --path 5 4 3
python examples.py --path 5 6 1
~~~

默认模式复核[已记录的实验结果](verification/examples.json)。路径部分覆盖 q 从 1 到 10，r 从 2 到 9，t 从 0 到 r，共 520 组。合并部分检查深度 2 到 8 及计数 0、1、2 组成的 21 种状态的 9,261 个有序三元组。将两种合并顺序与直接合并比较，仅用于回归检测。

| q | r | t | 目标点数 | 原末层边数 | 新末层边数 | 定理所用分母 |
|---|---|---|---|---|---|---|
| 2 | 2 | 0 | 18 | 1 | 1 | 5 |
| 3 | 2 | 0 | 23 | 0 | 2 | 6 |
| 8 | 2 | 0 | 48 | 0 | 7 | 6 |
| 5 | 4 | 3 | 73 | 0 | 4 | 10 |
| 5 | 6 | 1 | 73 | 0 | 4 | 14 |

最后两行的输入都是七片链，根分别放在第四和第六个关节点。脚本只输出结构计数和定理公式。它不会尝试枚举所有合法配额、近似最小起点或通过数值拟合发现幂次。

## 可复核边界

* 核验覆盖本仓库的全部 Lean 模块。外部工具链和匹配版本的 mathlib 等依赖使用已有构建，未重新构建 Lean 编译器及整个外部依赖树。
* 复用的固定来源和本次改写见 [NOTICE](NOTICE.md)。日志不证明研究优先权。数学假设、量词和贡献的审查另见[论文](PAPER.md)及[先例比较](PRIORITY.md)。

## 检查其他森林输入

[探查程序](classify.py) 接受 [JSON 示例](example.json) 所示格式。arms 的第 i 项列出底点 i 所挂的所有长度，编号从零开始。edges 每项给一条无向底边。拒绝自环、重边、越界下标、负长度、非整数以及有圈底图。

~~~sh
python classify.py example.json
python classify.py
~~~

程序取最大臂长 r。先选有长 r 臂的点所在的全部分量，输出 active。twin 列出有两条满长臂的点。missing_positive_pair 和 unsupported 便于查找失败的局部条件。程序还把臂完全展开，求出每轮种子，从全部强制点开始不断删除没有种子资格且在当前集合内度小于二的点，输出 levels，最后记录新旧检验的诱导边。

返回 classify 表示命中[森林判据](Rainbow/Frame100.lean#L105)。返回 evenExact 使用[一般冲突与森林下界](Rainbow/Frame100.lean#L96)。返回 null 表示程序没有找到受支持的证书，不能解释为下界失败、线性阶或无穷阈值。无参数模式检查 520 种路径、五种其他配置和六种非法输入。仅建议用于小图，展开完整图的内存和时间随输入增长。程序不属于 Lean 信任基础，也没有声称这份 Python 实现本身经过形式化验证。

沿用的六个上游模块中有关闭未用节变量提示的局部设置，均保留固定来源的原始字节。该设置不影响类型检查、公理审计或内核重放。本次新增模块只在四处提高局部证明搜索的心跳预算。
