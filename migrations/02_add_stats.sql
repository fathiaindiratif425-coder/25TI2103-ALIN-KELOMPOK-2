-- Migrasi 02: statistik pemain (berapa kali pemain terdeteksi Trainer)
ALTER TABLE player_saves ADD COLUMN spotted_count INTEGER NOT NULL DEFAULT 0;
