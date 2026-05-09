---
name: ui-motion-assets
description: Plan AI-generated or 3D-style UI motion assets in a tool-agnostic way across web, mobile, desktop, dashboard, kiosk, embedded, game/tool, and product-demo surfaces. Use when Codex needs image, video, product render, exploded-view, rotating object, opening background, scroll/gesture/timeline sequence source, generated asset prompt, shot spec, white or transparent-background compositing rule, motion acceptance criteria, or provider-neutral asset workflow for a high-value UI.
---

# UI Motion Assets

Use this skill to plan motion assets that serve the interface. A motion asset is justified only when it improves attention, comprehension, trust, or task flow.

## Reference Map

- Read `../../references/ui-workflow-sop.md` for the full asset pipeline and provider policy.
- Read `../../references/prompt-templates.md` for base image, motion render, exploded view, hero, and scroll sequence prompts.

## Asset Planning Workflow

1. **Purpose**
   - Define the asset job: attention, product explanation, proof, transition, atmosphere, or user-controlled exploration.
   - Reject motion that is only ornamental if it delays comprehension or action.

2. **Asset Type**
   - Choose the minimum useful type: static product image, short motion loop, transparent/white-background render, exploded view, rotating object, scroll frame source, or interactive 3D scene.
   - Use real product assets when available. Generated assets must not invent misleading product details.

3. **Shot Spec**
   - Specify subject, camera, lens feel, framing, aspect ratio, background, lighting, material, duration, and motion path.
   - Include no-text, no-watermark, no-extra-object, and full-subject-in-frame constraints when relevant.

4. **Provider Policy**
   - Keep providers swappable unless the user requires a named tool.
   - If using a named provider, verify current capabilities, costs, and usage limits before depending on them.
   - Generate multiple candidates only when the quality risk justifies the extra cost/time.

5. **Acceptance Criteria**
   - Define what must remain consistent, what must be legible, what must stay inside frame, and what artifacts fail the asset.
   - Require a poster/static fallback for runtime integration.

6. **Handoff**
   - For scroll-controlled playback, hand off to `$ui-scroll-performance`.
   - For final visual QA, hand off to `$ui-auditor`.

## Output Shape

Return:

- asset purpose
- asset type and placement
- shot specification
- generation prompt
- acceptance criteria
- fallback requirement
- integration notes

## Hard Rules

- Do not put text inside generated motion unless the user explicitly requires it.
- Do not let generated visuals imply product capabilities that are not true.
- Do not use white-background compositing if the UI background, lighting, or edge treatment makes the asset look pasted in.
- Do not claim temporal consistency, resolution, or file-size benefits without checking the produced asset.
