-- ============================================
-- PeakDay — Supabase Setup
-- Run this in Supabase → SQL Editor
-- ============================================

-- 1. Create table
CREATE TABLE IF NOT EXISTS schedule_blocks (
  id          BIGSERIAL PRIMARY KEY,
  day_type    TEXT NOT NULL CHECK (day_type IN ('default','football','saturday')),
  section     TEXT,
  title       TEXT NOT NULL,
  icon        TEXT DEFAULT '📌',
  description TEXT,
  time_label  TEXT,
  time_start  NUMERIC,   -- decimal hour e.g. 5.5 = 5:30 AM
  time_end    NUMERIC,
  tag         TEXT DEFAULT 'routine' CHECK (tag IN ('routine','focus','body','rest','football')),
  enabled     BOOLEAN DEFAULT TRUE,
  sort_order  INTEGER DEFAULT 0,
  created_at  TIMESTAMPTZ DEFAULT NOW()
);

-- 2. Enable Row Level Security
ALTER TABLE schedule_blocks ENABLE ROW LEVEL SECURITY;

-- 3. Allow public read (anon key can read)
CREATE POLICY "Public read" ON schedule_blocks
  FOR SELECT USING (true);

-- 4. Allow authenticated writes (your admin panel uses anon key, so allow all for now)
-- For tighter security later you can add Supabase Auth
CREATE POLICY "Allow all writes" ON schedule_blocks
  FOR ALL USING (true) WITH CHECK (true);

-- 5. Seed data — Mon/Wed/Fri/Sun (default days)
INSERT INTO schedule_blocks (day_type,section,title,icon,description,time_label,time_start,time_end,tag,sort_order) VALUES
('default','Morning — Activation & Focus','Wake Up & Activate','🌅','Wake · Brush teeth · 3 sets push-ups · Cold shower. Cortisol peaks here — use it.','5:00',5,5.5,'routine',1),
('default','Morning — Activation & Focus','Markets & Community','📈','Check markets · Manage trades · Update Telegram · Review X. Prime focus window.','5:30',5.5,7,'focus',2),
('default','Morning — Activation & Focus','Breakfast','🍳','Protein-rich fuel. Eat 45–60 mins before gym for best performance.','7:00',7,8,'routine',3),
('default','Morning — Activation & Focus','Gym — Morning Session','🏋️','Muscle strength peaks late morning. Better gains than training on empty stomach.','8:00',8,9.5,'body',4),
('default','Morning — Activation & Focus','Return, Bath & Clean','🏠','Back home · Bath · Clean the house while you''re still warm and in motion.','9:30',9.5,10.5,'routine',5),
('default','Midday — Second Focus & Reset','Markets & Community','📊','Second market session · Trades · Telegram update · X check.','10:30',10.5,12,'focus',6),
('default','Midday — Second Focus & Reset','Noon Nap','😴','20–30 mins max. Aligns with body''s natural 12–2 PM dip. Set an alarm.','12:00',12,13,'rest',7),
('default','Afternoon — Reactivation','Push-ups & Reset','💪','2–3 sets after waking. Clears post-nap grogginess fast.','1:00',13,13.5,'body',8),
('default','Afternoon — Reactivation','Markets & Community','📉','Third check-in · Trade wrap-up or monitoring · Community updates.','1:30',13.5,16,'focus',9),
('default','Evening — Training & Wind-down','Evening Gym Session','🏃','Reaction time and coordination peak in late afternoon. Second session hits different.','4:00',16,17.5,'body',10),
('default','Evening — Training & Wind-down','Return, Brush & Shower','🚿','Post-gym hygiene · Brush teeth · Wind-down begins.','5:30',17.5,18.5,'routine',11),
('default','Evening — Training & Wind-down','Dinner & Shows','🍽️','Eat well, enjoy your shows. Dim screens. Avoid heavy meals past 8 PM.','6:30',18.5,21.5,'rest',12),
('default','Evening — Training & Wind-down','Sleep','🌙','7–8 hrs. Dark, cool room. This is when your body builds everything you worked for.','9:30',21.5,29,'rest',13),

-- Tue/Thu (football days)
('football','Morning — Same activation','Wake Up & Activate','🌅','Wake · Brush · Push-ups · Cold shower.','5:00',5,5.5,'routine',1),
('football','Morning — Same activation','Markets & Community','📈','Markets · Trades · Telegram · X. Peak morning focus window.','5:30',5.5,7,'focus',2),
('football','Morning — Same activation','Breakfast','🍳','Fuel up before gym.','7:00',7,8,'routine',3),
('football','Morning — Same activation','Gym — Light Morning Session','🏋️','Go lighter today. Football at 4 PM. Prioritise mobility & preserve your legs.','8:00',8,9.5,'body',4),
('football','Morning — Same activation','Return, Bath & Clean','🏠','Bath · House clean while warm.','9:30',9.5,10.5,'routine',5),
('football','Morning — Same activation','Markets & Community','📊','Second market session.','10:30',10.5,12,'focus',6),
('football','Morning — Same activation','Noon Nap','😴','20–30 mins. Critical today — your legs need rest before training.','12:00',12,13,'rest',7),
('football','Morning — Same activation','Push-ups + Markets','📉','Post-nap push-ups to reactivate · Third market check · Community updates.','1:00',13,16,'focus',8),
('football','Evening — Football Training','Kit Up & Head Out','🎽','Get your kit on · light snack if needed · head to training.','3:30',15.5,16,'routine',9),
('football','Evening — Football Training','Football Training','⚽','No gym this evening. Football is the session. Give it everything.','4:00',16,18,'football',10),
('football','Evening — Football Training','Return, Brush & Shower','🚿','Post-training hygiene routine.','6:00',18,19,'routine',11),
('football','Evening — Football Training','Dinner & Shows','🍽️','Refuel properly. Higher carbs tonight — double training day.','7:00',19,21.5,'rest',12),
('football','Evening — Football Training','Sleep','🌙','Prioritise tonight — two-session day recovery. Body repairs while you sleep.','9:30',21.5,29,'rest',13),

-- Saturday
('saturday','Morning — Football Session','Wake Up & Activate','🌅','Wake · Brush · Light push-ups · Bath. Keep volume easy — football ahead.','5:00',5,5.5,'routine',1),
('saturday','Morning — Football Session','Markets & Community','📈','Morning market check · Trades · Telegram · X.','5:30',5.5,7,'focus',2),
('saturday','Morning — Football Session','Pre-Football Breakfast','🍳','Carb-forward meal. Eat 60–90 mins before training.','7:00',7,8,'routine',3),
('saturday','Morning — Football Session','Football Training','⚽','No gym this morning. Football is your session. Go all in.','8:00',8,10,'football',4),
('saturday','Morning — Football Session','Return, Bath & Recovery Meal','🏠','Bath · Clean · Refuel with a good recovery meal. Protein + carbs.','10:00',10,11.5,'routine',5),
('saturday','Midday — Markets & Deep Rest','Markets & Community','📊','Mid-day market check · Telegram update.','11:30',11.5,12.5,'focus',6),
('saturday','Midday — Markets & Deep Rest','Noon Nap','😴','30–45 mins today is fine — active recovery day. Let the body rebuild.','12:30',12.5,13.5,'rest',7),
('saturday','Midday — Markets & Deep Rest','Push-ups + Markets','📉','Post-nap reactivation · Third market check · Community updates.','1:30',13.5,16,'focus',8),
('saturday','Evening — Light & Wind-down','Optional Light Session','🚶','Stretch, walk, or light mobility only. Listen to your body.','4:00',16,17.5,'body',9),
('saturday','Evening — Light & Wind-down','Brush & Shower','🚿','Evening hygiene · wind-down begins.','5:30',17.5,19,'routine',10),
('saturday','Evening — Light & Wind-down','Dinner & Shows','🍽️','Saturday recovery meal. Enjoy your evening — you earned it.','7:00',19,21.5,'rest',11),
('saturday','Evening — Light & Wind-down','Sleep','🌙','Big week starts tomorrow. Rest well.','9:30',21.5,29,'rest',12);
