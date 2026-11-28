import { defineConfig, devices } from '@playwright/test';

export default defineConfig({
  testDir: './exploration',
  testMatch: 'targeted-bughunt.spec.ts',
  workers: 1,
  fullyParallel: false,
  retries: 0,
  reporter: [['list'], ['html', {outputFolder: 'bughunt-report', open: 'never'}]],
  use: {
    baseURL: 'http://localhost:8081',
    trace: 'retain-on-failure',
    screenshot: 'only-on-failure',
    video: 'retain-on-failure',
  },
  projects: [
    { name: 'chromium', use: {...devices['Desktop Chrome']} },
    { name: 'firefox', use: {...devices['Desktop Firefox']} }
  ]
});
