---
name: ui-visual-direction
description: Convert product intent into concrete UI visual direction across web, mobile, desktop, dashboard, kiosk, embedded, game/tool, and product-demo surfaces. Use when Codex needs to define audience, first visible state, hierarchy, layout system, typography, spacing, color roles, imagery rules, visual character, anti-generic constraints, luxury or high-value UI aesthetics, or design direction before implementing a landing page, SaaS screen, dashboard, mobile view, desktop view, or animated interface.
---

# UI Visual Direction

Use this skill to turn vague design intent into implementable UI direction. The output should tell a builder what to make, not merely describe an aesthetic mood.

## Reference Map

- Read `../../references/ui-workflow-sop.md` when this direction belongs to the broader UI workflow.
- Read `../../references/prompt-templates.md` for the visual direction brief template.

## Direction Workflow

1. **User and Task**
   - State the target user, their goal, their trust barrier, and the primary action.
   - If the user only gives a subject, infer a likely user and clearly mark it as an assumption.

2. **First Visible State**
   - Define what must be understood within the first glance: product/category, concrete value, proof/current state, and next action.
   - Specify the focal point and what should be visually secondary.

3. **Layout System**
   - Choose a practical layout pattern: product-led hero, dashboard/workbench, mobile task flow, desktop command surface, kiosk flow, editorial product proof, comparison flow, configurator, or another domain-fit pattern.
   - Define density, section order or screen order, grid behavior, adaptive behavior, and mobile/desktop/surface-specific hierarchy.

4. **Visual System**
   - Specify type scale, spacing rhythm, color roles, surface treatment, radius, border/shadow behavior, and icon/control style.
   - Keep the system small. Too many near-duplicate values signal weak direction.

5. **Product Evidence**
   - Require concrete evidence where trust is needed: screenshots, diagrams, component details, workflow states, metrics, before/after views, customer proof, or material close-ups.
   - Reject empty abstract claims unless they are backed by visible evidence.

6. **Intentional Character**
   - Define one controlled signature move: a distinctive composition, product motif, interaction, copy style, or domain-specific visual language.
   - Avoid random gradients, decorative blobs, fake depth, and generic "premium" styling.

## Output Shape

Return:

- target user and primary task
- first-visible-state hierarchy
- layout and responsive direction
- visual system rules
- required product evidence
- one signature move
- anti-patterns to avoid

## Failure Conditions

- The direction is only adjectives.
- The first visible state does not tell the user what the product is or what to do.
- The design depends on oversized text and stacked cards for hierarchy.
- The proposed character weakens readability, accessibility, or task flow.
