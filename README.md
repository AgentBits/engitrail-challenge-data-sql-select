# EngiTrail data challenge: First SQL queries

A practice challenge from the [EngiTrail](https://engitrail.com) data track. Level: **Beginner**.
Interview type: **coding**.

## The problem

A small online shop keeps its customers, products and orders in a database
(`data/shop.sql`). The team keeps asking the same six questions, and right now someone answers each
one by scrolling through the tables by hand.

Write one SQL query per question, each in its own file in `queries/`. Each query must work on
**any** data in these tables, not just the rows you can see: EngiTrail checks them against extra rows.

| File                          | Returns these columns                   | Which rows, in which order                                                                                                                  |
| ----------------------------- | --------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------- |
| `cheap-products.sql`          | `product_id`, `name`, `price_cents`     | Products still sold (`discontinued = 0`) that cost under 10.00 (`price_cents` below 1000). Cheapest first; same price by `name`.            |
| `customers-without-phone.sql` | `customer_id`, `name`                   | Customers with no phone number: `phone` is `NULL` **or** an empty string. By `name`, then `customer_id`.                                    |
| `london-customers.sql`        | `customer_id`, `name`, `email`          | Customers whose `city` is London in any letter case (`London`, `london`, `LONDON`). By `name`, then `customer_id`.                          |
| `recent-orders.sql`           | `order_id`, `customer_id`, `ordered_at` | The 5 newest orders by `ordered_at`, newest first. Same time: the higher `order_id` first.                                                  |
| `unshipped-orders.sql`        | `order_id`, `ordered_at`                | Orders that are `paid` but haven't shipped (`shipped_at` is `NULL`). Oldest first; same time by `order_id`.                                 |
| `mug-search.sql`              | `product_id`, `name`                    | Products whose name contains `mug` anywhere, in any letter case, discontinued or not (so `Smugglers` counts). By `name`, then `product_id`. |

## Constraints

- One `SELECT` statement per file. Don't change the tables, the data or `src/`.
- Return exactly the columns listed, with those names, in that order.
- Never write answers into the query, such as `WHERE product_id IN (9, 2, 5)`: the extra rows will
  catch it.
- Remember that `NULL` is not a value you can compare with `=`: use `IS NULL`.

## Done means

- All six queries return the right rows, in the right order, with the right columns, on any data.
- `NULL` and empty phone numbers both count as "no phone", and London matches in any letter case.
- Ties are broken exactly as the table says.
- The starter tests and the template's own tests pass, and `npm run typecheck` is clean.

## Getting started

New to this? You need [Node.js](https://nodejs.org) 22.18 or newer. Then:

```sh
npm ci
npm test            # the starter tests fail until you write the queries
npm run typecheck
```

To see what a query returns while you work on it:

```sh
npm run query -- cheap-products
```

1. On GitHub, click **Use this template** to make your own copy of this repository.
2. In EngiTrail, open the challenge and connect your copy.
3. Plan your approach on the challenge's Plan board, then build it on the branch EngiTrail
   creates and open a pull request.

When you submit, EngiTrail runs these tests plus extra checks of the same rules on the commit you
submit. Their code isn't shown, so build to the rules above rather than to the tests.
