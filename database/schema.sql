CREATE TABLE coffee_shop (
  id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  name text NOT NULL
);
CREATE TABLE employee (
  id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  shop_id integer NOT NULL REFERENCES coffee_shop(id),
  name text NOT NULL,
  position text NOT NULL CHECK (position IN ('barista','manager','owner'))
);
CREATE TABLE drink (
  id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  name text NOT NULL,
  price numeric(10,2) NOT NULL CHECK (price >= 0),
  available boolean NOT NULL DEFAULT true
);
CREATE TABLE ingredient (
  id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  name text NOT NULL,
  unit text NOT NULL
);
CREATE TABLE recipe (
  drink_id integer REFERENCES drink(id),
  ingredient_id integer REFERENCES ingredient(id),
  quantity numeric(12,3) NOT NULL CHECK (quantity > 0),
  PRIMARY KEY (drink_id, ingredient_id)
);
CREATE TABLE customer_order (
  id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  shop_id integer NOT NULL REFERENCES coffee_shop(id),
  barista_id integer REFERENCES employee(id),
  channel text NOT NULL CHECK (channel IN ('pwa','counter')),
  status text NOT NULL CHECK (status IN ('new','confirmed','cooking','ready','issued','cancelled')),
  created_at timestamptz NOT NULL DEFAULT now(),
  issued_at timestamptz
);
CREATE TABLE order_item (
  id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  order_id integer NOT NULL REFERENCES customer_order(id),
  drink_id integer NOT NULL REFERENCES drink(id),
  quantity integer NOT NULL CHECK (quantity > 0),
  unit_price numeric(10,2) NOT NULL CHECK (unit_price >= 0)
);
CREATE TABLE stock (
  shop_id integer REFERENCES coffee_shop(id),
  ingredient_id integer REFERENCES ingredient(id),
  quantity numeric(12,3) NOT NULL CHECK (quantity >= 0),
  threshold numeric(12,3) NOT NULL CHECK (threshold >= 0),
  PRIMARY KEY (shop_id, ingredient_id)
);
CREATE TABLE stock_movement (
  id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  shop_id integer NOT NULL REFERENCES coffee_shop(id),
  ingredient_id integer NOT NULL REFERENCES ingredient(id),
  order_id integer REFERENCES customer_order(id),
  quantity numeric(12,3) NOT NULL CHECK (quantity <> 0),
  created_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE stock_alert (
  id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  shop_id integer NOT NULL REFERENCES coffee_shop(id),
  ingredient_id integer NOT NULL REFERENCES ingredient(id),
  created_at timestamptz NOT NULL DEFAULT now(),
  reviewed_at timestamptz
);
