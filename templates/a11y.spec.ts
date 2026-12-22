import AxeBuilder from "@axe-core/playwright";
import { expect, test, type Page } from "@playwright/test";

const WCAG_TAGS = ["wcag2a", "wcag2aa", "wcag21a", "wcag21aa"];

async function expectNoA11yViolations(page: Page, contextLabel: string) {
  await page.evaluate(async () => {
    const finiteAnimations = document
      .getAnimations()
      .filter((a) => a.effect?.getTiming().iterations !== Infinity);
    await Promise.all(
      finiteAnimations.map((animation) => animation.finished.catch(() => {}))
    );
  });

  // Wait for requestAnimationFrame-driven opacity animations (e.g. Framer Motion)
  // to settle so AxeBuilder never samples mid-fade contrast ratios.
  await page
    .waitForFunction(
      () => {
        const els = document.querySelectorAll("main section, .cb-pane, main p");
        return Array.from(els).every((el) => {
          let cur: HTMLElement | null = el as HTMLElement;
          while (cur) {
            const style = getComputedStyle(cur);
            if (style.display === "none") return true;
            if (parseFloat(style.opacity) < 0.99) return false;
            cur = cur.parentElement;
          }
          return true;
        });
      },
      { timeout: 4000 }
    )
    .catch(() => {});

  const results = await new AxeBuilder({ page })
    .withTags(WCAG_TAGS)
    .analyze();

  const summary = results.violations.map((v) => ({
    id: v.id,
    impact: v.impact,
    help: v.help,
    nodes: v.nodes.map((n) => ({
      target: n.target.join(" > "),
      summary: n.failureSummary,
    })),
  }));

  expect(
    summary,
    `Accessibility violations found on ${contextLabel}`
  ).toEqual([]);
}

test.describe("Accessibility (WCAG 2.1 AA)", () => {
  test.beforeEach(async ({ page }) => {
    await page.emulateMedia({ reducedMotion: "reduce" });
  });

  test("home page has no axe violations", async ({ page }) => {
    await page.goto("/");
    await expectNoA11yViolations(page, "home page (/)");
  });
});
