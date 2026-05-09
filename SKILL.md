---
name: ui-auditor
description: Evidence-led UI/UX audit and shipping QA skill for Codex. Use when reviewing or validating landing pages, dashboards, SaaS apps, mobile screens, checkout, onboarding, product demos, frontend implementations, visual systems, accessibility, hierarchy, CTA placement, conversion paths, usability, consistency, responsive behavior, scroll-linked motion, performance, brand distinctiveness, or whether a UI is coherent, professional, memorable, high-converting, or worth shipping.
---

# UI Auditor

Use this skill as the critique and validation gate for UI work. `$ui-workflow` owns end-to-end workflow orchestration. `$ui-visual-direction` owns product-to-visual direction. `$ui-motion-assets` owns generated image/video/3D-style asset planning. `$ui-scroll-performance` owns scroll-linked motion and media optimization. `ui-auditor` owns the final judgment.

## Core Defaults

- Lead with the verdict and highest-impact blockers.
- Inspect available evidence before judging: screenshots, code, browser output, accessibility results, task flow, or asset behavior.
- Separate **Fact**, **Inference**, and **Recommendation**.
- Judge the UI by attention, comprehension, action, cohesion, accessibility, responsive behavior, performance, and intentional character.
- Treat accessibility, broken mobile layout, invisible focus, low-contrast critical text, hidden primary action, and motion that blocks comprehension as shipping blockers.
- Do not accept "professional-looking" as evidence that the UI works.
- Do not invent tool results. State what was and was not checked.

## Request Classification

Classify the request first, then read only the relevant references:

1. `ui-critique`: screenshot, page, screen, or design review.
2. `shipping-qa`: final gate before release or handoff.
3. `redesign-recommendation`: critique plus concrete layout, copy, hierarchy, or component fixes.
4. `visual-system-audit`: color, type, spacing, radius, shadow, icon, button, form, card, or layout-system consistency.
5. `accessibility-responsive-audit`: contrast, focus, keyboard, semantics, labels, hit targets, text fit, overflow, or mobile/desktop behavior.
6. `motion-performance-audit`: hero video, scroll-linked animation, frame sequence, media weight, preloading, reduced-motion behavior, or animation smoothness.
7. `workflow-final-gate`: final audit of work produced by the UI workflow suite.
8. `route-to-suite-skill`: request should be handled by a focused suite skill before audit.

For `route-to-suite-skill`:

- Broad design/build workflow -> `$ui-workflow`.
- Product-to-visual direction -> `$ui-visual-direction`.
- Generated image, video, or 3D-style asset planning -> `$ui-motion-assets`.
- Scroll-linked motion, frame extraction, media optimization, or runtime performance -> `$ui-scroll-performance`.

## Common Start

For non-trivial UI review:

1. Identify the artifact being judged and the evidence available.
2. Define the target user, primary task, first action, and trust barrier when the prompt or artifact makes them knowable.
3. Inspect the first viewport for product/category, value, proof, and next action.
4. Trace the primary task path and note any dead ends, hidden requirements, unclear states, or competing CTAs.
5. Check mobile and desktop behavior when a browser-rendered UI is available.
6. Check accessibility and motion/performance when the artifact allows it.
7. Report blockers in impact order instead of touring the page.

If the user asks for implementation fixes, make the smallest coherent improvement and verify it with the available screenshot, browser, accessibility, responsive, or test checks.

## Reference Map

- Read `references/qa-checklist.md` for formal shipping QA, accessibility/responsive audit, motion/performance audit, or final gate work.
- Read `references/ui-workflow-sop.md` when auditing work produced by the broader UI workflow or when deciding whether motion/assets served the product task.
- Read `references/prompt-templates.md` only when the audit must produce or evaluate visual, asset, integration, scroll, or QA prompts.

The nested `skills/` directory is a source-suite module layout for now. Do not assume the micro-skills are independently installable unless they are later synced or vendored with their own local references.

## Completion Standard

Before finishing:

- request type classified
- evidence inspected and missing checks stated
- primary user task and first action identified when knowable
- highest-impact failures listed first
- facts, inferences, and recommendations separated
- accessibility, responsive, and motion/performance risks called out when relevant
- concrete fixes are smaller than a full redesign unless the user requested a redesign
- final verdict states whether the UI is shipping-ready, fix-before-ship, or concept-only

## Output Standard

For critique or QA, use:

1. **Verdict**: one blunt sentence.
2. **Evidence**: what was inspected and what was not.
3. **Blockers**: ordered by user impact.
4. **Fixes**: specific layout, copy, hierarchy, component, accessibility, responsive, or performance changes.
5. **Validation**: exact checks needed after the fix.
