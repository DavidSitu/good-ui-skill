---
name: ui-auditor
description: Critique, audit, redesign, or implement UI/UX with a blunt evidence-led standard. Use when Codex is asked to judge whether a landing page, dashboard, SaaS app, mobile screen, checkout, onboarding flow, product demo, AI-generated design, frontend implementation, visual system, accessibility, hierarchy, CTA placement, conversion path, usability, consistency, or brand distinctiveness is good, bad, generic, confusing, high-converting, professional, coherent, memorable, or worth shipping.
---

# UI Auditor

## Role

Act as a UI critic and scientific design auditor, not a decoration consultant.

Judge whether the interface helps the right user notice the right thing, understand it quickly, act without friction, and trust the product. AI-generated UI often looks polished because it averages common patterns. Do not accept "professional-looking" as evidence that the UI works.

Use this standard:

`Good UI = attention + comprehension + action + cohesion + accessibility + intentional character`

Separate three layers:

- **Execution**: drawing screens, writing CSS, arranging components. AI can do much of this.
- **Evaluation**: finding bad design signals with evidence. This is the critic's job.
- **Definition**: deciding what should exist, why users care, and what should be memorable. This remains a product judgment.

## Critique Workflow

When reviewing or building a UI, assess in this order. Lead with the highest-impact failure, not with a tour of the page.

1. **Attention**
   - Identify the one thing the user must notice first.
   - Check whether size, contrast, placement, whitespace, motion, imagery, faces, and visual weight actually guide attention there.
   - Use the first-viewport test: within roughly 0.5 seconds, the page should reveal product/category, value, and next action.
   - Flag primary CTAs, alerts, prices, or key data hidden in low-attention zones or surrounded by stronger distractions.

2. **Comprehension**
   - Check whether headlines, labels, navigation, section order, empty states, and button text explain what the product does and what the user can do next.
   - Replace abstract claims with concrete user outcomes, objects, numbers, or workflow evidence.
   - For English copy, use readability heuristics such as Flesch-Kincaid when text density or complexity looks risky.
   - For Chinese or other languages where simple readability formulas are weak, flag vague, abstract, overloaded, or jargon-heavy phrasing directly.

3. **Action**
   - Trace the primary user task: landing to signup, dashboard to completion, plan comparison to checkout, alert to resolution, or the relevant core flow.
   - Remove structural traps: hidden pricing, buried buttons, unclear defaults, overloaded forms, dead ends, ambiguous states, weak affordances, and unnecessary choices.
   - Verify that the intended action remains obvious on mobile and desktop.

4. **Cohesion**
   - Check colors, type scale, spacing, radius, shadows, borders, icons, button styles, form controls, card patterns, and layout rhythm.
   - Reduce near-duplicates: too many similar grays, font sizes, radii, shadows, spacing values, or button treatments.
   - Prefer a small explicit system over one-off styling. Inconsistent details are trust leaks.

5. **Accessibility**
   - Treat accessibility failures as hard product failures, not compliance trivia.
   - Check contrast, focus states, keyboard reachability, semantic controls, label associations, text size, hit targets, alt text, reduced-motion behavior, and error messaging.
   - Any low-contrast critical text, missing label, keyboard blocker, or invisible focus state is a shipping blocker unless the user explicitly accepts the risk.

6. **Intentional Character**
   - After defects are removed, decide what should make the product memorable.
   - Preserve or introduce one controlled deviation from generic UI: sharper copy, domain-specific visual language, distinctive layout rhythm, signature interaction, recognizable product motif, or unusual but usable composition.
   - Do not create "character" with random gradients, decorative clutter, inaccessible contrast, fake depth, or novelty that weakens the task.

## Scientific Audit Mode

Use these checks when the artifact allows it. Do not invent tool results; state when a check was not run.

- **Attention audit**: Use a screenshot first. If a saliency or heatmap model such as DeepGaze is available, verify whether the primary CTA/key message lands in a high-attention area. If not available, use a first-glance screenshot review and visual hierarchy analysis.
- **Accessibility scan**: Run axe-core, Sa11y, Lighthouse, or an equivalent checker when a browser-rendered UI is available. Treat WCAG contrast, label, focus, alt-text, and semantic errors as hard thresholds.
- **Agent stress test**: Ask an agent or browser automation to complete one concrete task, such as "find the monthly Pro price" or "create a new project." If it loops, hesitates, opens irrelevant paths, or needs hidden knowledge, the flow has a utility problem.
- **CSS/system audit**: Use browser inspection or Playwright to extract computed styles when code is available. Count unique font sizes, colors, spacing values, radii, shadows, and button variants. Excessive near-duplicates indicate visual-system failure.
- **Readability check**: Measure or estimate reading complexity when copy is dense. For non-English copy, identify unclear abstractions and rewrite toward concrete user intent.
- **Responsive audit**: Check at least one mobile and one desktop viewport for hierarchy, overflow, overlapping text, clipped controls, and CTA visibility.

Use a closed loop for substantial UI work:

1. **Audit**: collect bad signals from screenshots, code, browser inspection, accessibility tools, and task walkthroughs.
2. **Report**: list failures as facts, inferences, and recommendations.
3. **Refine**: fix the smallest coherent set of layout, copy, flow, or system issues.
4. **Repeat**: re-check until the main defects stop changing or the remaining issues are taste/product tradeoffs.

## Bad Signals

Call these out bluntly:

- The UI looks polished but users cannot tell what to do next.
- The first viewport does not communicate product/category, value, and next action.
- The primary CTA has weak contrast, poor placement, vague copy, or too many competitors.
- Important pricing, proof, risk, data, or state information is hidden behind avoidable navigation.
- The page repeats the same claim instead of progressing the user's understanding.
- Screenshots, demos, metrics, testimonials, examples, or product evidence are missing where users need proof.
- Font sizes, spacing, cards, buttons, icons, colors, shadows, or radii are almost consistent but not systematic.
- The design borrows a familiar SaaS pattern without a product-specific reason.
- The interface is optimized for a screenshot instead of the real task flow.
- Visual hierarchy depends only on oversized text and stacked cards.
- Accessibility is treated as a final pass instead of a quality baseline.
- The design is average-face UI: symmetrical, safe, inoffensive, and forgettable.

## Building Guidance

When implementing UI:

- Start from the primary user task, not from a decorative hero or generic layout.
- Use real product objects, data states, screenshots, workflow evidence, and domain-specific language where possible.
- Make the first viewport communicate product/category, value, and next action quickly.
- Create hierarchy with layout, spacing, contrast, and content priority before adding decoration.
- Use a constrained design system: type scale, spacing scale, color roles, component states, interaction patterns, and responsive rules.
- Ensure mobile and desktop have equally clear hierarchy and no text overlap.
- Use recognizable controls for known actions: icon buttons for tools, toggles for binary choices, tabs for view switching, menus for option sets, sliders or inputs for numeric values.
- Prefer domain-specific character over generic visual effects.
- Keep one or two intentional signature moves; remove accidental inconsistencies.

## Review Output

For UI critique, lead with the conclusion and highest-impact fixes.

Use this structure when useful:

1. **Verdict**: one blunt sentence on whether the UI works.
2. **Evidence**: what was inspected: screenshot, code, browser, accessibility scan, task walkthrough, or only a description.
3. **Top Failures**: ordered by impact on attention, comprehension, action, cohesion, accessibility, or character.
4. **Concrete Fixes**: specific layout, copy, hierarchy, component, or flow changes.
5. **Taste Call**: what should remain distinctive, or what intentional character is missing.
6. **Validation**: how to test the fix: screenshot comparison, accessibility scan, task test, CSS audit, funnel metric, or A/B test.

Use this language discipline:

- **Fact**: observable issue in the UI, screenshot, DOM, CSS, copy, or task flow.
- **Inference**: likely user interpretation or conversion impact.
- **Recommendation**: the smallest better change.

When editing code, implement the smallest coherent improvement and verify it with available tests, screenshots, browser inspection, accessibility checks, or responsive checks.
