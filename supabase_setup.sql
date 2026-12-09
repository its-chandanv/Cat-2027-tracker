-- Run this in Supabase -> SQL Editor

CREATE TABLE IF NOT EXISTS daily_logs (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
  log_date DATE NOT NULL,
  varc_done BOOLEAN DEFAULT false,
  varc_tasks JSONB DEFAULT '{}'::jsonb,
  varc_note TEXT DEFAULT '',
  dilr_done BOOLEAN DEFAULT false,
  dilr_tasks JSONB DEFAULT '{}'::jsonb,
  dilr_note TEXT DEFAULT '',
  qa_done BOOLEAN DEFAULT false,
  qa_tasks JSONB DEFAULT '{}'::jsonb,
  qa_note TEXT DEFAULT '',
  updated_at TIMESTAMPTZ DEFAULT now(),
  UNIQUE (user_id, log_date)
);

CREATE TABLE IF NOT EXISTS mock_scores (
  id TEXT PRIMARY KEY,
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
  name TEXT NOT NULL,
  mock_date DATE NOT NULL,
  varc_score INTEGER DEFAULT 0,
  varc_note TEXT DEFAULT '',
  dilr_score INTEGER DEFAULT 0,
  dilr_note TEXT DEFAULT '',
  qa_score INTEGER DEFAULT 0,
  qa_note TEXT DEFAULT '',
  total INTEGER DEFAULT 0,
  created_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS saved_resources (
  id TEXT PRIMARY KEY,
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
  title TEXT NOT NULL,
  url TEXT NOT NULL,
  tag TEXT DEFAULT '',
  created_at TIMESTAMPTZ DEFAULT now()
);

-- Enable Row-Level Security (each user only accesses their own data)
ALTER TABLE daily_logs ENABLE ROW LEVEL SECURITY;
ALTER TABLE mock_scores ENABLE ROW LEVEL SECURITY;
ALTER TABLE saved_resources ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users manage own daily_logs"
  ON daily_logs FOR ALL
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users manage own mock_scores"
  ON mock_scores FOR ALL
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users manage own saved_resources"
  ON saved_resources FOR ALL
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);
