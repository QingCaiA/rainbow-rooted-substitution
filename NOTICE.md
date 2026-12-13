# 署名、许可与来源

QingCaiA，2026 年 12 月 13 日。OpenAI Codex 参与研究设计、证明、形式化、实验、查新、核验和写作。没有独立同行评审。

* 本仓库的 Lean 代码、脚本及配置按 [MIT](LICENSE) 发布，保留上游 MIT 原文。
* 论文、图示、说明、定理索引与查新报告按 [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) 发布。再利用时请注明 QingCaiA、[作品链接](https://github.com/QingCaiA/rainbow-rooted-substitution)、许可证及所作修改。
* 本库没有分发外部软件包、外部论文、第三方形式化源码或编译产物。

## 复用清单

直接来源为 QingCaiA 的 [rainbow-quota-spectrum 固定版本](https://github.com/QingCaiA/rainbow-quota-spectrum/tree/084253e8b56743a79bafb16fb6e4661e3f1553e7)。其 [MIT 许可](https://github.com/QingCaiA/rainbow-quota-spectrum/blob/084253e8b56743a79bafb16fb6e4661e3f1553e7/LICENSE)及[归属说明](https://github.com/QingCaiA/rainbow-quota-spectrum/blob/084253e8b56743a79bafb16fb6e4661e3f1553e7/NOTICE.md)记载此前工作，尤其是 [rainbow-triangle-ranks](https://github.com/QingCaiA/rainbow-triangle-ranks/tree/ba405479f99763a5127a010591df27fe6e59de1a)。[逐文件摘要](verification/upstream.tsv)列出未经修改的 139 个上游证明模块、重放工具及六项配置和许可文件。复用范围是 Laws96 与 Geometry96 的导入闭包。旧定理用于证明新定理，原成果的数学归属保持不变。

带 100 后缀的模块为本次发展。Convex100 重用 Lock96 的有序染色构造并改写递归论证，Supply100 改写 Abundance96、Count92 和 Teams92 的组与秩证明，Attach100 将 Pack96、Join96 的同长度预算推广到逐根预算。Mixed100 复用 Forest96 与 Fringe 的层选择思路。Frame100 的起点和极限证明沿用 Laws96、Law92 的框架。Compose100、Ports100、Strict100、Separation100 处理合成、根坐标、原判据失效及极限分离。Capacity100 与 Widths100 沿用 Batches、Layers 中的整笔支付及内集有序构造，Sharp100 把第 4 节的组计数与零预付上界配在同一尺度，Exponent100 处理实指数。verify.py 和 Audit.lean 改写自直接上游的相应文件。

## 外部依赖及原始许可

| Dependency | License at the version used |
|---|---|
| Lean 4.19.0 | [Apache 2.0](https://github.com/leanprover/lean4/blob/v4.19.0/LICENSE) and [bundled notices](https://github.com/leanprover/lean4/blob/v4.19.0/LICENSES) |
| mathlib | [Apache 2.0](https://github.com/leanprover-community/mathlib4/blob/c44e0c8ee63ca166450922a373c7409c5d26b00b/LICENSE) |
| plausible | [Apache 2.0](https://github.com/leanprover-community/plausible/blob/77e08eddc486491d7b9e470926b3dbe50319451a/LICENSE) |
| LeanSearchClient | [Apache 2.0](https://github.com/leanprover-community/LeanSearchClient/blob/25078369972d295301f5a1e53c3e5850cf6d9d4c/LICENSE) |
| importGraph | [Apache 2.0](https://github.com/leanprover-community/import-graph/blob/e6a9f0f5ee3ccf7443a0070f92b62f8db12ae82b/LICENSE) |
| ProofWidgets | [Apache 2.0](https://github.com/leanprover-community/ProofWidgets4/blob/c4919189477c3221e6a204008998b0d724f49904/LICENSE) |
| aesop | [Apache 2.0](https://github.com/leanprover-community/aesop/blob/5d50b08dedd7d69b3d9b3176e0d58a23af228884/LICENSE) |
| Qq | [Apache 2.0](https://github.com/leanprover-community/quote4/blob/fa4f7f15d97591a9cf3aa7724ba371c7fc6dda02/LICENSE) |
| batteries | [Apache 2.0](https://github.com/leanprover-community/batteries/blob/f5d04a9c4973d401c8c92500711518f7c656f034/LICENSE) |
| Cli | [MIT](https://github.com/leanprover/lean4-cli/blob/02dbd02bc00ec4916e99b04b2245b30200e200d0/LICENSE) |
