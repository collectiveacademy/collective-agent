# Design check rubric

The checker's own rubric. It is short on purpose and does not load the maker's skill.

## Accessibility
- Text contrast 4.5:1 (large text 3:1). Secondary text on colour is tinted, not grey.
- Every control has a visible focus state and a text label or accessible name. Images have alt text.
- Heading order is logical; interactive elements are real buttons or links.
- Colour is never the only signal.

## Responsive
- No horizontal scroll at 390 px. No fixed width that breaks on a phone.
- Touch targets at least 44 x 44 px.
- Real copy fits at every width: no clipped or overlapping text.

## Type and space
- Body text about 66 characters per line. One clear type scale; titles larger than body.
- Tight groups, generous gaps between groups, more space above a heading than below.
- Nothing under 11 px at 1280.

## Consistency
- One set of tokens: colours, radii (6 px), spacing, one type scale. Fail any value outside `DESIGN.md` or `tokens.css` when the project has them.
- One accent colour, used only on the main element.
- States exist where they apply: hover, disabled, loading, error, empty.

## Generic-template tells (fail each)
- Same-size cards of icon, heading and text as the page structure; nested cards.
- Big number plus small label plus supporting stats as the hero.
- A kicker or eyebrow above a heading; section numbers with no meaning.
- Gradient text; glass or blur as decoration; a coloured side border above 1 px on cards or alerts.
- Hard offset box shadows; emoji or glyphs in place of icons.
- A modal where no interruption is needed.

## Copy
- Controls name their action. Errors name the problem and the way out.
- Every requirement in the brief is present and findable in seconds.
