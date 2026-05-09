---
name: ui-workflow
description: Orchestrate tool-agnostic UI design and implementation workflows across web, mobile, desktop, dashboard, kiosk, embedded, game/tool, and product-demo surfaces. Use when Codex needs to turn a product brief into complete UI direction, high-value landing page or app plan, 3D-style or animated interface workflow, motion asset plan, interaction strategy, implementation sequence, responsive/adaptive QA, or handoff across ui-visual-direction, ui-motion-assets, ui-scroll-performance, and ui-auditor.
---

# UI Workflow

Use this skill as the coordinator for a full UI design/build loop. It is not a style guide by itself; it routes work through focused skills and keeps the workflow grounded in evidence across the target UI surface.

## Reference Map

- Read `../../references/ui-workflow-sop.md` for the full workflow and provider policy.
- Read `../../references/prompt-templates.md` when generating reusable prompts.
- Read `../../references/qa-checklist.md` before final QA or shipping decisions.

## Default Workflow

1. **Brief**
   - Identify product/category, target UI surface, target user, primary task, trust barrier, first action, and required proof.
   - If the user gives only a subject, infer a conservative target audience and state the assumption.

2. **Visual Direction**
   - Use `$ui-visual-direction` to define first visible state, hierarchy, layout, typography, spacing, visual character, and anti-generic constraints.
   - Do not start from a decorative hero. Start from the user's task and the evidence needed to create trust.

3. **Motion Asset Plan**
   - Use `$ui-motion-assets` only when animation, 3D-style assets, generated imagery, video, or product motion is materially useful.
   - Define the asset's job before producing prompts: attention, explanation, proof, transition, or tactile control.

4. **Implementation Path**
   - For frontend code, inspect the existing stack, components, design system, asset pipeline, and responsive rules before editing.
   - Keep the first build slice small enough to verify with screenshots, responsive checks, and accessibility checks.
   - Use real product objects, workflow states, screenshots, metrics, or domain-specific copy where possible.

5. **Scroll and Performance**
   - Use `$ui-scroll-performance` for scroll-linked, gesture-linked, timeline-linked, or state-driven animation, video-to-frame conversion, media preloading, reduced-motion fallback, and runtime smoothness.
   - Do not treat video playback as the default for controlled motion. Use an image sequence or platform-native animation pipeline when deterministic frame control is needed.

6. **Audit Gate**
   - Use `$ui-auditor` as the final gate before calling the work complete.
   - Report checks run, checks not run, blockers, and the smallest coherent fixes.

## Output Shape

For a plan, return:

- visual direction
- asset plan
- implementation sequence
- performance strategy
- QA gates

For completed implementation, return:

- files changed
- asset decisions
- verification run
- unresolved risks

## Hard Rules

- Keep named providers swappable unless the user explicitly requires one.
- Verify current pricing or product capabilities before relying on them.
- Do not promise production readiness, cost, or delivery time without evidence.
- Do not let motion compete with comprehension or the primary action.
- Treat accessibility and responsive behavior as baseline quality, not a final polish pass.
