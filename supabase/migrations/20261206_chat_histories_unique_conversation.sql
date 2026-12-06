-- The app saves each Glow AI conversation with upsert(onConflict: 'user_id,issue_key'), which needs
-- a unique key on those columns. Without it every save fails with 400 and no message is sent.
DO $$ BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'chat_histories_user_issue_key') THEN
    ALTER TABLE public.chat_histories
      ADD CONSTRAINT chat_histories_user_issue_key UNIQUE (user_id, issue_key);
  END IF;
END $$;
