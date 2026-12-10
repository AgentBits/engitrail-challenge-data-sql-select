-- A small made-up shop. Prices are in cents so sums never have rounding errors.
CREATE TABLE customers (
  customer_id INTEGER PRIMARY KEY,
  name        TEXT NOT NULL,
  email       TEXT NOT NULL,
  city        TEXT,
  phone       TEXT
);

CREATE TABLE products (
  product_id   INTEGER PRIMARY KEY,
  name         TEXT NOT NULL,
  price_cents  INTEGER NOT NULL,
  discontinued INTEGER NOT NULL DEFAULT 0 -- 1 means no longer sold
);

CREATE TABLE orders (
  order_id    INTEGER PRIMARY KEY,
  customer_id INTEGER NOT NULL REFERENCES customers (customer_id),
  ordered_at  TEXT NOT NULL, -- ISO 8601, UTC
  status      TEXT NOT NULL, -- 'pending', 'paid', 'cancelled'
  shipped_at  TEXT           -- NULL until it ships
);

INSERT INTO customers VALUES
  (1, 'Amara Okafor',  'amara@example.com',  'London',     '+44 20 7946 0101'),
  (2, 'Ben Carter',    'ben@example.com',    'Leeds',      NULL),
  (3, 'Chen Wei',      'chen@example.com',   'london',     '+44 20 7946 0102'),
  (4, 'Diya Patel',    'diya@example.com',   'Manchester', ''),
  (5, 'Elena Rossi',   'elena@example.com',  'LONDON',     NULL),
  (6, 'Femi Adeyemi',  'femi@example.com',   NULL,         '+44 161 496 0103'),
  (7, 'Grace Lee',     'grace@example.com',  'Bristol',    '+44 117 496 0104'),
  (8, 'Hugo Martin',   'hugo@example.com',   'London',     NULL);

INSERT INTO products VALUES
  (1,  'Blue Mug',            850,  0),
  (2,  'Notebook A5',         450,  0),
  (3,  'Desk Lamp',           2999, 0),
  (4,  'Coffee MUG (large)',  1000, 0),
  (5,  'Pencil Set',          450,  0),
  (6,  'Travel mug',          1499, 1),
  (7,  'Sticker Pack',        199,  1),
  (8,  'Water Bottle',        1250, 0),
  (9,  'Bookmark',            99,   0),
  (10, 'Smugglers Map Print', 999,  0);

INSERT INTO orders VALUES
  (1,  1, '2026-11-01T09:15:00Z', 'paid',      '2026-11-02T10:00:00Z'),
  (2,  2, '2026-11-03T14:20:00Z', 'paid',      NULL),
  (3,  3, '2026-11-05T08:05:00Z', 'cancelled', NULL),
  (4,  1, '2026-11-07T19:45:00Z', 'paid',      NULL),
  (5,  4, '2026-11-08T11:00:00Z', 'pending',   NULL),
  (6,  5, '2026-11-10T16:30:00Z', 'paid',      '2026-11-11T09:00:00Z'),
  (7,  6, '2026-11-12T12:00:00Z', 'paid',      NULL),
  (8,  7, '2026-11-12T12:00:00Z', 'paid',      '2026-11-13T15:00:00Z'),
  (9,  8, '2026-11-14T10:10:00Z', 'pending',   NULL),
  (10, 2, '2026-11-15T17:25:00Z', 'paid',      NULL),
  (11, 3, '2026-11-15T17:25:00Z', 'paid',      '2026-11-16T08:00:00Z'),
  (12, 5, '2026-11-16T07:50:00Z', 'cancelled', NULL);
