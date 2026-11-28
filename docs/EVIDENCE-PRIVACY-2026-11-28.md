# Evidence privacy and transparent screenshot redactions

This reviewed package contains public-safe copies of **two** screenshots, with the original unredacted files retained in the **tester-provided source ZIP**, not published here:

1. [`BH-08-invalid-login`](../bugs/evidence/BH-08-invalid-login_20261119.png): obscured a Chrome password-manager suggestion popup that displayed a stored example account and masked password. The login error text remains visible. The obscured popup is not evidence of an application defect.
2. [`BH-08-valid-login`](../bugs/evidence/BH-08-valid-login_20261119.png): obscured the sample customer email within the account details form. The authenticated `My account`/`Log out` page remains visible.

**Method:** opaque digital rectangles with explanatory text were applied to exact regions in the public copy; there was no fabrication of application behavior. For confidential review, the original images and ZIP can be supplied through an authorized private channel if permitted.

The other images include seeded product data, browser chrome, or synthetic test accounts. A visual spot review was performed, but **no tool can certify that all 109 screenshot files are free of every private detail**. Inspect every screenshot before a public Git push, especially browser toolbars, saved password prompts, email fields and URL query strings. Do not upload credentials, `.env` files or live customer data.
