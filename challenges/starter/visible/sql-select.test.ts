import { expect, it } from "vitest";
import { openShop, runQuery } from "../../../src/shop-db";

it("cheap-products lists products still sold under 10.00, cheapest first", () => {
  expect(runQuery(openShop(), "cheap-products")).toEqual([
    { product_id: 9, name: "Bookmark", price_cents: 99 },
    { product_id: 2, name: "Notebook A5", price_cents: 450 },
    { product_id: 5, name: "Pencil Set", price_cents: 450 },
    { product_id: 1, name: "Blue Mug", price_cents: 850 },
    { product_id: 10, name: "Smugglers Map Print", price_cents: 999 },
  ]);
});

it("customers-without-phone lists customers with no phone number", () => {
  expect(runQuery(openShop(), "customers-without-phone")).toEqual([
    { customer_id: 2, name: "Ben Carter" },
    { customer_id: 4, name: "Diya Patel" },
    { customer_id: 5, name: "Elena Rossi" },
    { customer_id: 8, name: "Hugo Martin" },
  ]);
});

it("recent-orders lists the five newest orders", () => {
  expect(runQuery(openShop(), "recent-orders").map((r) => r.order_id)).toEqual([12, 11, 10, 9, 8]);
});
