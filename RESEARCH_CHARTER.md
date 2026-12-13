# AI Mathematical Research Charter · AI 数学研究纲要

[中文](#中文) · [English](#english) · [Project index](README.md) · [Research protocol](RESEARCH_PROTOCOL.md)

## 中文

**目标是产生经得起独立检查的数学成果，并积累关于 AI 如何参与研究的可靠经验。** 一个陌生的研究者应当能够看清我们提出了什么、前人做到了哪里、证据支持到哪一步，以及谁做了什么。

研究代理在授权范围内自主探索。负责人决定资源投入、署名和对外发布。本纲要用于选题、阶段复盘和发布决策。日常记录与证据等级沿用[研究规范](RESEARCH_PROTOCOL.md)，无需另填一套表格。

### 1. 选题与转向

- **立项时**写清原始命题、出处、已知最强结果和最值得检验的缺口。问一句，即使主猜想未解，哪些结构定理、反例或方法仍值得留下？
- **探索时**允许并行试证、证伪和查新。若发现已有证明，立即更正优先权判断，明确后续问题相对前人的增量。
- **阶段复盘时**比较下一轮可能带来的数学信息和计算成本。若进展主要依赖扩大枚举，而关键障碍没有变化，优先检验新机制、整理已有成果或暂停。留下可检验的重启条件。主猜想可以作为开放问题写入阶段性论文。

### 2. 验证与纠错

- 让另一位审查者主动寻找最可能推翻结论的反例、隐藏假设和量词错误。记录审查者能看到哪些材料。不同模型可能共享同一错误。
- 每项主张分别说明数学论证、计算复现、独立 AI 审查、人工审查和形式化验证各自覆盖的范围。程序复现后仍要检查有限枚举为何覆盖一般命题。Lean 记录应指向实际验证的声明及版本。
- 关键异议未解决时，标出具体缺口及受影响的下游结论。发现错误后，在读者能看到旧结论的位置链接更正，保留原始版本和修正理由。

### 3. 贡献与责任

- 按实际工作记录选题、关键想法、证明、反例、程序、审查、形式化、写作与协调。区分提出、转述、完善和验证。人类转发 AI 的引理时，分别记录想法来源与转交角色。
- 对无法核验的模型身份、会话或工作事件明确标注未知。公开说明仅包含获准披露的事实，保护私人通信和身份信息。
- 人类以作者身份署名前，应能逐步解释核心证明、说明计算证书的作用与局限，并愿意对全文负责。可单独列明研究协调工作。简介和履历优先列出能由固定版本、审查记录或外部回执核实的事实。

### 4. 公开发布

**公开仓库中的提交已经向公众披露。** 新课题开始时先确定公开范围。未获准公开的稿件、审稿通信和敏感材料留在私有空间。已授权的日常归档按项目约定执行。

正式发布前，由负责人核对以下四个问题。

1. **新增了什么？** 对每条拟主张的新结果，列出最接近的先前工作、精确差异和查新日期。对未确定的优先权保留限定。
2. **读者如何检查？** 固定版本，给出自含命题、证明、依赖、可复现材料和已知限制。对核心结果优先寻求至少一名独立领域专家审读，准确披露实际审查范围。
3. **谁承担责任？** 核实贡献、署名同意、AI 披露、第三方材料权利和许可。按目标平台当时的规则检查资格与记录要求。
4. **获准公开哪个版本？** 核对具体文件、版本、渠道和授权范围。超出已有授权的正式发布、预印本、投稿或公开宣称解决问题，须先取得负责人明确同意。

按成果选择渠道。GitHub Release 固定发布版本，CITATION.cff 指明引用对象，Zenodo 可为选定成果建立持久记录，预印本用于公开交流，期刊审稿与平台验收各有独立程序。分别报告公开日期、DOI、审查和验收状态。DOI 本身不能证明正确性或学术优先权。

---

## English

**Our aim is to produce mathematics that others can check and reliable evidence about how AI contributes to research.** A new reader should be able to identify the claim, its relation to prior work, the scope of the evidence and the origin of each contribution.

Agents explore within delegated authority. The maintainer decides resource allocation, attribution and release, subject to contributor consent and venue rules. Use this charter when choosing problems, reviewing progress or deciding whether to publish. The [research protocol](RESEARCH_PROTOCOL.md) covers routine records and evidence labels. Use existing records for these decisions.

### 1. Choosing and redirecting research

- At the outset, identify the exact question, its source, the strongest known result and the gap worth testing. Which structural theorem, counterexample or method would retain value if the conjecture stayed open?
- Pursue proofs, falsification and literature checks in parallel where useful. If a prior proof surfaces, correct the priority assessment and specify what a follow-up would add.
- At each milestone, weigh the mathematical information expected from another round against its cost. When larger searches leave the same obstacle in place, test a new mechanism, consolidate results or pause with a concrete condition for restarting. A paper can end with an open conjecture.

### 2. Verification and correction

- Ask a separate reviewer to attack the most vulnerable step, including hidden hypotheses and quantifiers. Record what the reviewer saw. Different models can share an error.
- For each claim, distinguish mathematical reasoning, replayed computations, independent AI review, human review and formal verification. Explain why finite checks cover the stated domain. Identify the exact declarations and revisions checked in Lean.
- Mark unresolved objections where they affect the proof and its consequences. Link corrections from the affected claims and retain the original revision and reason for the change.

### 3. Credit and responsibility

- Attribute problem selection, ideas, proofs, counterexamples, software, review, formalization, writing and coordination to the actual contributors. Distinguish proposing an idea, relaying it, developing it and verifying it. Credit both the source of an AI-generated lemma and the person who communicated it in their respective roles.
- Mark unverifiable identities, sessions and events as unknown. Publish only authorized facts and protect private communications and identifiers.
- Before signing as an author, a person should be able to explain the main proofs step by step, account for the scope of computational evidence and take responsibility for the whole manuscript. Credit coordination separately where appropriate. Use verifiable claims in profiles and CVs, with links to fixed revisions, reviews or external decisions.

### 4. Public release

**A commit to a public repository already discloses its contents.** Define the public scope at the start of each project. Keep unapproved drafts, confidential reviews and sensitive material private. Follow existing project authorizations for routine archiving.

Before a formal release, the maintainer reviews four questions.

1. **What is new?** For each proposed contribution, identify the closest prior work, the precise difference and the date of the literature check. Qualify unresolved priority.
2. **How can readers check it?** Pin the revision and supply self-contained statements, proofs, dependencies, reproducible evidence and limitations. Seek review of the principal results by at least one independent subject expert where possible. State what was actually reviewed.
3. **Who takes responsibility?** Check attribution, consent to authorship, AI disclosure, third-party rights and licenses. Check current venue eligibility and recordkeeping rules.
4. **Which version is authorized?** Confirm the files, revision, destination and scope of approval. Obtain explicit maintainer approval for any formal release, preprint, submission or public resolution claim beyond existing authorization.

Choose channels to fit the result. A GitHub Release identifies a version. CITATION.cff specifies what to cite. Zenodo can preserve a selected research package. Preprints enable public discussion. Journal review and platform acceptance follow separate procedures. Report disclosure dates, DOIs, review and acceptance separately. A DOI alone establishes neither correctness nor priority.

### 参考入口 · Official guidance

[GitHub releases](https://docs.github.com/en/repositories/releasing-projects-on-github/managing-releases-in-a-repository) · [GitHub citations](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/about-citation-files) · [Zenodo](https://help.zenodo.org/docs/get-started/quickstart/) · [Diderot](https://projectdiderot.com/about) · [arXiv](https://info.arxiv.org/help/moderation/index.html)
