---
name: good-ui
description: Evaluate, critique, redesign, or implement user interfaces so they work beyond surface-level polish. Use when Codex is asked to improve UI/UX, review a landing page, dashboard, SaaS app, mobile screen, marketing page, onboarding flow, checkout, product demo, AI-generated design, frontend visual quality, accessibility, hierarchy, CTA placement, conversion, usability, consistency, or distinctiveness. Also use when a user asks whether a UI is good, generic, confusing, high-converting, professional, coherent, or memorable.
---

# Good UI

## Principle

Treat good UI as functional communication, not decoration.

Good UI helps users notice the right thing, understand it quickly, take action without friction, and trust that the product is coherent. AI-generated UI often reaches generic polish quickly, but it tends to average existing patterns. Do not mistake "professional-looking" for effective, memorable, or usable.

Use this formula:

`Good UI = clarity + usability + consistency + accessibility + intentional character`

AI can help with execution and defect removal. Human judgment decides what matters, what should be emphasized, and what intentional uniqueness should remain.

## Evaluation Workflow

When reviewing or building a UI, assess it in this order:

1. **Attention**
   - Identify the one thing users must notice first.
   - Check whether size, contrast, position, spacing, motion, imagery, and visual weight actually guide attention there.
   - Flag CTAs, key messages, alerts, or primary data hidden in low-attention areas.

2. **Understanding**
   - Check whether the headline, labels, navigation, section structure, empty states, and button text explain what the product does and what the user can do next.
   - Replace vague or abstract copy with concrete user outcomes.
   - Avoid cleverness when the user is still trying to understand the product.

3. **Action**
   - Trace the primary flow: landing to signup, dashboard to task completion, plan comparison to checkout, alert to resolution, or whatever the screen is meant to enable.
   - Remove friction: missing next steps, unclear buttons, hidden pricing, overloaded forms, weak defaults, dead ends, ambiguous states, and unnecessary choices.
   - Verify that the intended action remains obvious on mobile and desktop.

4. **Consistency**
   - Check colors, type scale, spacing, radius, shadows, borders, icons, button styles, form controls, cards, and layout rhythm.
   - Reduce near-duplicates: too many similar grays, font sizes, button treatments, spacing values, or card styles.
   - Prefer a small, explicit system over one-off styling.

5. **Accessibility**
   - Check contrast, focus states, keyboard reachability, semantic controls, label associations, text size, hit targets, and reduced-motion behavior when relevant.
   - Treat accessibility failures as product quality failures, not compliance trivia.

6. **Intentional Character**
   - After fixing obvious defects, decide what should make the product memorable.
   - Preserve or introduce a controlled deviation from generic UI: distinctive layout rhythm, sharper copy, domain-specific visual language, signature interaction, unusual but usable composition, or a recognizable product motif.
   - Do not add character through random gradients, decorative clutter, inaccessible contrast, or novelty that weakens the task.

## Warning Signs

Call out these issues bluntly:

- The UI looks polished but users cannot tell what to do next.
- The primary CTA has weak contrast, poor placement, vague text, or too many competitors.
- The page repeats the same claim instead of progressing the user's understanding.
- Screenshots, demos, metrics, testimonials, or proof are missing where users need evidence.
- Font sizes, spacing, cards, buttons, icons, or colors are almost consistent but not actually systematic.
- The design borrows a familiar SaaS pattern without a product-specific reason.
- The interface is optimized for a screenshot rather than the real task flow.
- Visual hierarchy depends only on large text and cards.
- Accessibility is treated as a final pass instead of part of the design.
- The design is "average-face" UI: symmetrical, safe, inoffensive, and forgettable.

## Building Guidance

When implementing UI:

- Start from the primary user task, not from a hero section or decorative layout.
- Use real product objects, data states, screenshots, or workflow evidence where possible.
- Make the first viewport communicate product/category, value, and next action quickly.
- Create clear hierarchy with layout, spacing, contrast, and content priority before adding decoration.
- Use a constrained design system: type scale, spacing scale, color roles, component states, and interaction patterns.
- Ensure mobile and desktop have equally clear hierarchy and no text overlap.
- Use recognizable controls for known actions: icon buttons for tools, toggles for binary choices, tabs for view switching, menus for option sets, sliders or inputs for numeric values.
- Prefer domain-specific character over generic visual effects.

## Review Output

For UI critique, lead with the conclusion and highest-impact fixes.

Use this structure when useful:

1. **Verdict**: one blunt sentence on whether the UI works.
2. **Top Issues**: ordered by impact on attention, understanding, action, consistency, or accessibility.
3. **Concrete Fixes**: specific layout, copy, hierarchy, component, or flow changes.
4. **Taste Call**: what should remain distinctive or what intentional character is missing.
5. **Validation**: how to test the fix, such as screenshot comparison, accessibility checks, user task test, funnel metric, or A/B test.

Separate facts from inference:

- **Fact**: observable issue in the UI or code.
- **Inference**: likely user interpretation or conversion impact.
- **Recommendation**: the smallest better change.

When editing code, implement the smallest coherent improvement and verify it with available tests, screenshots, or browser inspection.
