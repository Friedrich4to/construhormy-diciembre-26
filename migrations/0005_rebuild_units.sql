-- Migration 0005: 2-building structure (A/B), 4 floors each, removes patio_m2
DROP TABLE IF EXISTS units;

CREATE TABLE units (
  id             INTEGER PRIMARY KEY AUTOINCREMENT,
  numero         TEXT UNIQUE NOT NULL,
  m2             REAL NOT NULL DEFAULT 0,
  terraza_m2     REAL,
  m2_total       REAL NOT NULL DEFAULT 0,
  disponibilidad TEXT NOT NULL DEFAULT 'available'
                   CHECK(disponibilidad IN ('available','reserved','sold')),
  tour_url       TEXT,
  gallery        TEXT NOT NULL DEFAULT '[]',
  precio         REAL NOT NULL DEFAULT 0
);

-- Edificio A
INSERT INTO units (numero, precio) VALUES
  ('A101', 100), ('A102', 100),
  ('A201', 140), ('A202', 140),
  ('A301', 140), ('A302', 140),
  ('A401', 200), ('A402', 200);

-- Edificio B
INSERT INTO units (numero, precio) VALUES
  ('B101', 100), ('B102', 100),
  ('B201', 140), ('B202', 140),
  ('B301', 140), ('B302', 140),
  ('B401', 200), ('B402', 200);
