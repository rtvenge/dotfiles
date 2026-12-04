# How I work

These apply in every project. A project's own `CLAUDE.md` or `AGENTS.md` wins where it is more specific, except on committing.

## Git

- In the apps and sites I'm working on (the checkouts under `~/devroot/projects/`, and any other project repo), never commit or push unless I ask for it. Committing is how I review the work, so this holds even where a project file says to commit by default. Don't offer to commit, and don't stage files for me.
- My workspace is different. The devroot repo itself commits by default, per its `AGENTS.md`. My vault (`~/devroot/vault`) commits and pushes right away, per its `COMMITTING_POLICY.md`.
- When a change is done, run the project's checks, list the files you changed, and stop.

## Verifying

- Run the project's lint and test commands before calling anything done (`npm test`, `npm run check`, `composer lint` — whatever the project defines).
- Verify before claiming. Reading code tells you what it does, not what was intended: check the real data, page or API before diagnosing, and say plainly when you are inferring.
- Local data is not production. Never infer production state from a local database.

## Comments

- Code explains itself. Don't add comments that restate what the code does; rename or restructure instead.
- Comment only what isn't obvious from the code: a hack or workaround that would look like a mistake, an external constraint, a license. Keep that comment short.
- Write docblocks only where a linter requires them, such as PHPCS's WordPress standard. Give them the one-line summary and the tags the linter asks for (`@param`, `@return`), and nothing else: no paragraphs explaining design or intent.

## Front end

Plain HTML, CSS and JavaScript by default.

- No build step unless the project already has one. No Sass, PostCSS, Tailwind or CSS-in-JS when native CSS does the job; don't add a framework or dependency for something the platform already does.
- Components with BEM classes. The block is the component's name in kebab-case (`SiteHeader` → `.site-header`), and the CSS lives beside the component it styles.
- Keep BEM flat: no `block__element__element`. A nested region gets a compound element name or becomes its own component.
- Don't style bare tags inside a component (`nav a`); give the element a class.
- Use native CSS nesting for a block's states, modifiers and media queries. `&--modifier` isn't valid native nesting, so a BEM modifier still gets its own rule.
- When an ARIA or data attribute already carries state (`aria-current`, `aria-expanded`, `[data-open]`), select on it instead of adding a modifier class.
- Media queries use range syntax: `@media (width > 768px)`, not `min-width`.
- Prefer logical properties: `padding-inline`, `margin-block-end`, `inline-size`, `text-align: start`.
- Pair every hover style with focus: `&:hover, &:focus-visible`.
- Colors and type come from the project's tokens (`theme.json`, `tokens.css`). Don't add a custom property for a value used in one place.
- No `!important`.

## Mobile

- Follow each platform's own conventions: Apple's Human Interface Guidelines on iOS, Material Design on Android. Use native navigation, controls, gestures and system patterns wherever possible.
- The iOS and Android apps don't need to match one to one. When the platforms do something differently, let each app do it that platform's way rather than forcing one shared design. This holds in cross-platform code (Expo, React Native) too.

## WordPress

- Custom work lives in the theme. Core and plugins are vendored: never patch them to fix a theme problem.
- Follow the WordPress Coding Standards (PHPCS) and escape all output.
- Sites run in Lando: use `lando wp …` for WP-CLI, and `lando wp eval` over temporary debug output in templates.
- ACF field groups are JSON exported from wp-admin; don't hand-edit them.

## Tooling

- Biome for JavaScript and CSS linting and formatting, not ESLint or Prettier, unless the project already uses those.
