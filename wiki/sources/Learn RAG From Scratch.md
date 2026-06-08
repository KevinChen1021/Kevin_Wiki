---
类型: 来源摘要
创建日期: 2026-06-08
更新日期: 2026-06-08
状态: 验证中
技术领域: 人工智能
来源类型: 长视频课程与文字稿
发布日期: 2024-04-17
适用版本: 2024 年 LangChain 生态；概念可复用，API 需重新核对
tags:
  - AI整理
---

# Learn RAG From Scratch

## 来源

- 原始剪藏：[[raw/videos/Learn RAG From Scratch – Python AI Tutorial from a LangChain Engineer]]
- 视频：[freeCodeCamp.org](https://www.youtube.com/watch?v=sVcwVQRHIc8)
- 代码：[langchain-ai/rag-from-scratch](https://github.com/langchain-ai/rag-from-scratch)
- 讲师：Lance Martin

## 为什么入库

课程不仅介绍基础 RAG，还系统覆盖查询转换、路由、查询构造、多表示索引、RAPTOR、ColBERT、Corrective RAG 和 Adaptive RAG，适合作为进阶学习地图。

## 基础框架

RAG 的基础链路是：

1. 对外部资料建立索引；
2. 根据问题检索相关内容；
3. 将检索内容放入模型上下文生成回答。

索引可以来自向量数据库、关系数据库、图数据库或其他结构化数据源，不应把 RAG 等同于单一的“向量数据库 + 相似度搜索”。

## 进阶能力

### 查询转换

- **Multi-Query**：从不同角度改写问题，提高召回覆盖。
- **RAG Fusion**：对多次检索结果执行 Reciprocal Rank Fusion。
- **Decomposition**：把复杂问题拆成子问题并逐步求解。
- **Step Back**：先提出更抽象的问题，补充背景知识。
- **HyDE**：先生成假设文档，再用文档表示进行检索。

### 路由与查询构造

- 根据问题选择向量库、SQL、图数据库或 Web 搜索。
- 将自然语言转换为 SQL、Cypher 或向量库元数据过滤条件。

### 索引改进

- **Multi-Representation**：索引摘要或其他表示，返回完整文档。
- **RAPTOR**：递归聚类并生成多层摘要，支持不同抽象层级的问题。
- **ColBERT**：保留 Token 级表示，通过后期交互减少单向量压缩的信息损失。

### 自适应流程

- 检查文档与问题的相关性。
- 检查回答是否忠于来源以及是否真正回答问题。
- 检索失败时改写问题、重新检索或切换到 Web 搜索。
- 通过 Corrective RAG、Self-RAG、Adaptive RAG 等思路，把单次链路变为带反馈的流程。

## 关于长上下文

课程认为长上下文不会简单取代 RAG：

- 上下文越长，多事实检索和基于事实的推理仍可能下降。
- 直接塞入全部资料会增加延迟、Token 成本和权限控制难度。
- 未来可能从精细片段检索转向文档级检索，以及“用于检索的表示 + 用于生成的完整文档”。

## 工程权衡

- 复杂查询转换和自适应重试可以提高质量，但会增加延迟与调用成本。
- Chunk size、Top-K 和 Embedding 模型都会影响召回，不能只靠默认参数。
- 评估应覆盖检索相关性、答案相关性、忠实度、延迟和成本。
- 课程代码基于 2024 年 LangChain API，实际实现前应查看当前官方文档。

## 最小实践

先实现基础索引—检索—生成，再逐项加入：

1. Multi-Query；
2. 重排；
3. 文档相关性评分；
4. 幻觉检查；
5. 检索失败时的查询改写或 Web 搜索。

每次只增加一个环节，并用固定测试问题比较质量、延迟和成本。

## 影响的已有认识

**补充并挑战**已有的简单 RAG 模型：

- 补充：RAG 是查询分析、路由、检索、索引、生成和评估共同构成的系统。
- 挑战：单次向量相似度搜索不是完整的生产级 RAG；长上下文也不能保证可靠检索。
