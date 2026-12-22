# Sources and design influences

Product baseline: **Closet-Digital-Plano-Completo.pdf**, dated 21/12/2026, pages 1–11; the source document is not committed to avoid unnecessary duplication. The proposed acceptance criteria and agent harness are new engineering guidance, not evidence of completed work.

AI engineering references (methodology adapted into original project-specific text):
- [Claude: steering Claude Code](https://claude.com/resources/articles/steering-claude-code-skills-hooks-rules-subagents-and-more) — separate persistent context, scoped knowledge, workflows, isolated specialists and deterministic lifecycle checks.
- [Agentic Coding: rules, skills, subagents and reflection](https://dev.to/burakboduroglu/agentic-coding-rules-skills-subagents-and-reflection-how-we-steer-models-so-multi-step-work-2l59) — integrate scoped outputs and review.
- [Rules, skills and subagents explained](https://medium.com/@arorapuneet29/i-was-confused-too-rules-skills-and-sub-agents-finally-explained-35f56ff77dbf) — don't overload permanent instructions.
- [Superpowers](https://github.com/obra/superpowers) — discovery, plan, TDD, independent review, verification. Not vendored or automatically installed.
- [AI Hero skills](https://www.aihero.dev/skills) — decision clarification → specification → small tickets → tests-first implementation → review → retro.
- [Claude Code extension overview](https://code.claude.com/docs/en/features-overview), [skills](https://code.claude.com/docs/en/skills), [subagents](https://code.claude.com/docs/en/sub-agents), [hooks](https://code.claude.com/docs/en/hooks).
- [Codex project skills](https://developers.openai.com/codex/skills) and [custom subagents](https://developers.openai.com/codex/subagents).
- [OpenAI: iterating Codex workflows](https://developers.openai.com/cookbook/examples/codex/iterating-development-workflows-with-codex) and [testing agent skills](https://developers.openai.com/blog/eval-skills).
- [Best README Template](https://github.com/YagoMilitao/Best-README-Template) — section layout and back-to-top navigation only.
- Apple primary docs: [SwiftUI](https://developer.apple.com/documentation/swiftui), [SwiftData](https://developer.apple.com/documentation/swiftdata), [Vision](https://developer.apple.com/documentation/vision), [PDFKit](https://developer.apple.com/documentation/pdfkit), [WatchConnectivity](https://developer.apple.com/documentation/watchconnectivity), [RealityKit](https://developer.apple.com/documentation/realitykit), [developer account](https://developer.apple.com/support/compare-memberships/).
