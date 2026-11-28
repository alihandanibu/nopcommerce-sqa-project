import { test, expect } from '@playwright/test';

/**
 * ADDITIONAL exploratory checks, NOT part of the graded 5-smoke+5-regression suite.
 * A failed assertion is a *candidate*, not proof of a nopCommerce product defect.
 * Reproduce manually in a fresh guest session before writing a BUG-XX report.
 */
const productUrl = '/apple-macbook-pro';
const money = '$7,200.00';

async function addMacBook(page: import('@playwright/test').Page, quantity: number) {
  await page.goto(productUrl);
  await page.locator('input.qty-input').fill(String(quantity));
  await page.locator('#add-to-cart-button-4').click();
}

test('@bughunt BH-01 repeated add-to-cart calculates correct quantity and total', async ({ page }) => {
  await addMacBook(page, 2);
  await expect(page.locator('.cart-qty')).toContainText('(2)');
  await addMacBook(page, 2);
  await expect(page.locator('.cart-qty')).toContainText('(4)');
  await page.goto('/cart');
  await expect(page.locator('input.qty-input')).toHaveValue('4');
  await expect(page.locator('.order-total .value-summary')).toContainText(money);
});

test('@bughunt BH-02 guest cart survives same-session page reload', async ({ page }) => {
  await addMacBook(page, 2);
  await expect(page.locator('.cart-qty')).toContainText('(2)');
  await page.goto('/cart');
  await expect(page.locator('input.qty-input')).toHaveValue('2');
  await page.reload();
  await expect(page.locator('input.qty-input')).toHaveValue('2');
  await expect(page.locator('.cart-qty')).toContainText('(2)');
});

test('@bughunt BH-03 decreasing cart quantity recalculates exact total', async ({ page }) => {
  await addMacBook(page, 3);
  await expect(page.locator('.cart-qty')).toContainText('(3)');
  await page.goto('/cart');
  await expect(page.locator('input.qty-input')).toHaveValue('3');
  await page.locator('[id^="quantity-down-"]').click();
  await expect(page.locator('input.qty-input')).toHaveValue('2');
  await expect(page.locator('.cart-qty')).toContainText('(2)');
  await expect(page.locator('.order-total .value-summary')).toContainText('$3,600.00');
});

test('@bughunt BH-04 search comparison: baseline versus lowercase term', async ({ page }) => {
  for (const term of ['MacBook','macbook']) {
    await page.goto('/');
    await page.locator('#small-searchterms').fill(term);
    await page.locator('.search-box-button').click();
    await expect(page.getByRole('link',{name:'Apple MacBook Pro', exact:true}).first(), `Search term ${term}`)
      .toBeVisible();
  }
});

test('@bughunt BH-05 search comparison: leading and trailing spaces', async ({ page }) => {
  for (const term of ['MacBook',' MacBook ']) {
    await page.goto('/');
    await page.locator('#small-searchterms').fill(term);
    await page.locator('.search-box-button').click();
    await expect(page.getByRole('link',{name:'Apple MacBook Pro', exact:true}).first(), `Search term ${JSON.stringify(term)}`)
      .toBeVisible();
  }
});
