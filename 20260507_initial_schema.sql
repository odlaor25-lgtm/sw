-- Supabase Migration (PostgreSQL)
-- This schema matches your D1 structure but uses Postgres types

CREATE TABLE IF NOT EXISTS swb_farmers (
  id             SERIAL PRIMARY KEY,
  cust_code      TEXT,
  full_name      TEXT NOT NULL,
  phone          TEXT,
  address        TEXT,
  quota_no       TEXT,
  year_type      TEXT DEFAULT 'y1',
  note           TEXT,
  is_active      INTEGER NOT NULL DEFAULT 1,
  created_at     TIMESTAMPTZ DEFAULT NOW(),
  updated_at     TIMESTAMPTZ DEFAULT NOW(),
  deleted_at     TIMESTAMPTZ
);

CREATE TABLE IF NOT EXISTS swb_pricing_configs (
  id             SERIAL PRIMARY KEY,
  pricing_key    TEXT NOT NULL UNIQUE,
  label_th       TEXT,
  price          DECIMAL(10,2) NOT NULL,
  category       TEXT,
  is_active      INTEGER DEFAULT 1,
  created_at     TIMESTAMPTZ DEFAULT NOW(),
  updated_at     TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS swb_billing (
  id               SERIAL PRIMARY KEY,
  bill_no          TEXT,
  bill_date        DATE NOT NULL,
  farmer_id        INTEGER REFERENCES swb_farmers(id),
  truck_license    TEXT,
  tons             DECIMAL(12,3) NOT NULL DEFAULT 0.000,
  ccs              DECIMAL(5,2),
  price_per_ton    DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  transport_fee    DECIMAL(10,2) DEFAULT 0.00,
  deductions       DECIMAL(10,2) DEFAULT 0.00,
  net_amount       DECIMAL(12,2) NOT NULL,
  is_paid          INTEGER NOT NULL DEFAULT 0,
  status           TEXT DEFAULT 'confirmed',
  created_at       TIMESTAMPTZ DEFAULT NOW()
);

-- Seed Data
INSERT INTO swb_pricing_configs (pricing_key, label_th, price, category) VALUES 
('CANE_PER_TON', 'ราคารับซื้ออ้อยต่อตัน', 450.00, 'REVENUE'),
('LEAF_STRIP', 'ค่าสางใบ', 35.00, 'SERVICE'),
('CUTTING', 'ค่าตัดอ้อย', 40.00, 'SERVICE'),
('LOADING', 'ค่าคีบ/โหลด', 30.00, 'SERVICE'),
('TRANSPORT', 'ค่าขนส่ง', 50.00, 'SERVICE');
