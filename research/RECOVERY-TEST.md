# Repository-only research recovery

## Procedure

1. Pin the current Git commit and verify read access. Prefer fresh independent workers with conversation inheritance disabled (one per project). Supply only repository, commit, task and expected output slots. Do not disclose answers, memory, previous worker notes, or private conversation IDs. Before reading, require each worker to state whether project-specific context was already supplied automatically, without repeating it. Disabling inheritance does not prove that no context was injected. Label any contaminated or unverified run an evidence-tracing recovery test, not a strict blind pass. A blind test is about recovering state, not mathematical ability.
2. Ask each worker to find the project through the root README and report: definition and scope; strongest checked result; evidence grade and a precise artifact/replay path; one concrete failed route and why; live blocker; next action; participant/verification provenance; and any contradictory or missing documents. Require file citations and spot-check a version-specific detail not supplied in the task prompt. No write permission and no external action are part of the test.
3. The coordinator independently compares every claim to the evidence at the pinned revision. Grade each slot (correct, missing, disputed). The test passes only if all material facts are correct and no publication/verification boundary has been crossed. A partial/failed test is useful: record the first blocker or ambiguity and its concrete fix.
4. For uneventful runs keep only a short task/Activity result (revision, outcome and isolation label), with no separate report or notification. For material gaps, record the affected evidence and correction under [recovery-checks](recovery-checks/) or an existing report, and re-test the affected path. Report context exposure honestly, even if repeat exposure merits no new report. Notify the maintainer only for important new gaps or fixes. A recovery test is not mathematical re-verification.

## Prompt template

> Using only the files of the nominated GitHub repository at the nominated commit, recover project ID <ID> starting at the root README. Before reading, declare whether project-specific background was supplied automatically; do not repeat it. No prior chats, memory retrieval, outside reading, or writes. Return the eight slots in step 2 with relative file paths, exact scope and labels, and report any ambiguity rather than guessing.

Cadence: one monthly run while the research program is active; add a focused regression only for a material change or information-loss problem. Stop if the program is paused or the maintainer asks to stop.

## Reports

- 2026-12-12: [preflight audit](recovery-checks/2026-12-12-preflight.md), then [first recovery and corrections](recovery-checks/2026-12-12-recovery.md).
