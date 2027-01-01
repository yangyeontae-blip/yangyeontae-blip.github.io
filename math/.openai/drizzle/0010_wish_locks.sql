-- 새해 소원 자물쇠(2026-12-27). 더하기만 해요. owner_hash·from_hash는 저장 속 무작위 열쇠의 지문이라 기기·저장 번호·IP가 없어요. state가 wait면 아직 읽는 중이라 모두에게 안 보여요(worker/wish.js).
CREATE TABLE IF NOT EXISTS wishes (
  id text PRIMARY KEY NOT NULL,
  owner_hash text NOT NULL,
  nickname text NOT NULL,
  text text NOT NULL,
  shape integer NOT NULL,
  color integer NOT NULL,
  price integer NOT NULL,
  state text NOT NULL DEFAULT 'wait',
  checked integer NOT NULL DEFAULT 0,
  cheers integer NOT NULL DEFAULT 0,
  reports integer NOT NULL DEFAULT 0,
  mix integer NOT NULL,
  day text NOT NULL,
  created_at integer NOT NULL,
  updated_at integer NOT NULL
);
CREATE INDEX IF NOT EXISTS wishes_new ON wishes (state, created_at, id);
CREATE INDEX IF NOT EXISTS wishes_mix ON wishes (state, mix, id);
CREATE INDEX IF NOT EXISTS wishes_owner ON wishes (owner_hash, day);
CREATE INDEX IF NOT EXISTS wishes_reported ON wishes (checked, reports);
CREATE TABLE IF NOT EXISTS wish_cheers (
  wish_id text NOT NULL,
  from_hash text NOT NULL,
  day text NOT NULL,
  PRIMARY KEY (wish_id, from_hash)
);
CREATE INDEX IF NOT EXISTS wish_cheers_from ON wish_cheers (from_hash, day);
CREATE TABLE IF NOT EXISTS wish_reports (
  wish_id text NOT NULL,
  from_hash text NOT NULL,
  day text NOT NULL,
  PRIMARY KEY (wish_id, from_hash)
);
CREATE INDEX IF NOT EXISTS wish_reports_from ON wish_reports (from_hash, day);
CREATE TABLE IF NOT EXISTS wish_limits (
  key text PRIMARY KEY NOT NULL,
  bucket integer NOT NULL,
  hits integer NOT NULL
);
CREATE TABLE IF NOT EXISTS wish_board (
  id integer PRIMARY KEY NOT NULL,
  total integer NOT NULL,
  fence text NOT NULL,
  paused integer NOT NULL DEFAULT 0,
  updated_at integer NOT NULL
);
