# UI QA Checklist

Use this as a formal gate for UI work. Report checks honestly. Do not imply browser, accessibility, or performance checks were run when they were not.

## Evidence Collected

- Screenshot inspected.
- Source code inspected.
- Browser-rendered desktop viewport inspected.
- Browser-rendered mobile viewport inspected.
- Accessibility tool run.
- Keyboard path checked.
- Motion or scroll interaction checked.
- Asset sizes checked.
- Build/test command run.

## Attention

- First viewport communicates product/category, value, proof, and next action.
- One primary action is visually dominant.
- Motion, imagery, and decoration support the focal point instead of competing with it.
- Prices, alerts, state, or critical data are not hidden in low-attention zones.

## Comprehension

- Headline and labels use concrete product language.
- Section order progresses the user's understanding instead of repeating claims.
- Empty, loading, error, and success states explain what happened and what to do next.
- Dense copy is simplified or chunked.
- Non-English copy is checked for vague abstractions and overloaded jargon.

## Action

- The primary task can be traced from entry to completion.
- CTAs are specific, reachable, and consistent across viewport sizes.
- Forms have clear defaults, labels, validation, errors, and recovery paths.
- No dead ends, hidden requirements, or ambiguous disabled states block the task.

## Cohesion

- Type scale, spacing, color roles, radius, shadows, borders, icons, and button treatments are systematic.
- Near-duplicate values are removed unless they represent intentional semantic roles.
- Component states are consistent across hover, focus, active, selected, disabled, loading, and error.
- The design has one controlled distinctive move, not scattered novelty.

## Accessibility

- Text and critical UI meet contrast expectations.
- Interactive controls are semantic and keyboard reachable.
- Focus states are visible.
- Form fields have labels and useful error text.
- Images and motion assets have appropriate alt text or are marked decorative.
- Hit targets are usable on touch devices.
- `prefers-reduced-motion` is respected.

## Responsive Behavior

- Check at least one mobile and one desktop viewport.
- Text does not overlap, clip, or overflow its container.
- Buttons and labels fit without awkward wrapping.
- The primary action remains visible or predictably reachable.
- Motion-heavy sections degrade gracefully on small screens.

## Motion and Performance

- Motion clarifies the product or task; it is not ornamental load.
- Scroll-linked motion is smooth, reversible, and not required for comprehension.
- A poster/static fallback exists.
- Frame sequences are compressed and loaded progressively.
- Heavy media does not block first meaningful content.
- Asset weights and runtime behavior are measured when performance is part of the request.

## Report Format

Use:

- **Verdict**: shipping-ready, fix before ship, or concept-only.
- **Evidence**: checks run and not run.
- **Blockers**: facts first, ordered by user impact.
- **Recommendations**: smallest coherent fixes.
- **Validation**: exact follow-up checks needed.
