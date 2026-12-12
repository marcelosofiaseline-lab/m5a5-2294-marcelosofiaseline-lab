# 🛒 M5A5: Retail Store Sales and Transaction System

**THIS IS AN EXAM. YOUR SUBMISSION REPOSITORY MUST BE IN THE HAU-6ADET ORGANIZATION AND MUST BE PRIVATE.**

[![Made with Codex](https://img.shields.io/badge/Made_with-Codex-D97757)](https://tjakoen.github.io/notes/ten-times-zero)

**Kind:** individual Dart prelim exam. You have 120 minutes. The exam is worth 100 points.

Build a console cashier that takes orders from multiple customers, validates input, applies a discount and simulated sales tax, accepts payment, and prints receipts and a closing report. The complete [exam brief](BRIEF.md) gives the product prices, discount tiers, receipt fields, examples, and detailed scoring bands.

## Allowed tools and resources

- **Allowed.** Use Visual Studio Code to edit your own code and its integrated terminal to run Dart and Git. Use GitHub only to open the assigned starter, work in your own private activity repository, push your work, and copy your commit link. You may consult the supplied Dart syntax reference.

- **Canvas.** Use Canvas only to read the activity instructions and submit your GitHub commit URL.

- **Prohibited.** No web searches, external documentation, other repositories, chat apps, help from other people, or copied code. Disable GitHub Copilot and any other AI or code-generation extensions before you start. Do not use ChatGPT or other AI tools. Work individually.

## Before you start

Follow the [setup guide](SETUP.md) if you are using the GitHub starter. Create a private copy with the name pattern **m5a5-CLASSCODE-USERNAME** and fill in student.json in your own copy. The starter uses the Dart SDK and runs from lib/main.dart. Submit the exact GitHub commit link in Canvas.

The [Dart syntax reference](DART_REFERENCE.md) is permitted during the exam. Follow the exam brief for all other rules.

## What to build

Run the starter first. It shows how to ask for a customer name. Fill in the menu with the codes, names, and prices in the brief, then write the product-code prompt and parsing. Work through the remaining TODOs in lib/main.dart, starting with one valid item. Once a single order works, add the payment retries and the loop for multiple customers.

1. Accept the customer's name and membership status. Show the product menu and use a switch to select each product.
2. Ask for a positive whole quantity. Keep accepting products until the customer finishes the order. An empty order cancels checkout.
3. Apply the one qualifying discount, then calculate the simulated 12% sales tax. Round the discount and tax to centavos before computing the payable amount.
4. Print a receipt after valid payment. For the core, reject invalid or insufficient payment with a message and end the order. For extension points, keep the order and retry payment.
5. For extension points, offer to process another customer and print the closing report.

## How it is graded

Start with one working sale for up to 75 points. Accept a customer and their membership status, take an order, compute the amount due, validate payment, and print a receipt. A program that completes the single-sale criteria can earn 75/100. Payment retries, the multi-customer loop, and the closing report earn extension points. Each criterion earns partial credit for the behavior that works.

| Stage | Criterion | Points |
| --- | --- | ---: |
| Single sale | Customer name and membership input | 10 |
| Single sale | Product menu and selection using switch-case | 10 |
| Single sale | Item quantities, order loop, and gross subtotal | 10 |
| Single sale | Discount rate and discount amount for members and regular customers | 15 |
| Single sale | Tax, payable amount, and change with correct rounding | 15 |
| Single sale | Accept a finite cash payment at least equal to the amount due. Reject invalid or insufficient payment without recording a sale. | 10 |
| Single sale | Readable receipt with the required fields | 5 |
| Extension | Product and quantity retries, empty-order handling, and another customer with fresh totals and sequential receipts | 10 |
| Extension | Closing sales report | 10 |
| Extension | Retry invalid or insufficient payment without losing the order | 5 |
| | **Total** | **100** |

Core check: Order one keyboard as a regular customer and pay PHP 1,000. Expect PHP 952.00 payable and PHP 48.00 change. In a separate run, pay PHP 900 and confirm no sale is recorded. Extension check: Enter PHP 900 and then PHP 1,000 in the same checkout. The program should keep the order and accept the second payment. The public test checks student.json only.

See the [build order and definition of done](BRIEF.md#build-it-in-this-order) for a quick worked check and what to finish before submitting.

## Check and submit your work

```sh
dart run lib/main.dart
dart analyze
```

Run the single-sale check before trying the extension scenarios. Commit and push your finished lib/main.dart to your private activity repo. On GitHub, open the finished commit, copy its full URL containing **/commit/**, and submit that URL using **Website URL** in Canvas.

---

[How I use Codex](https://tjakoen.github.io/notes/ten-times-zero)
