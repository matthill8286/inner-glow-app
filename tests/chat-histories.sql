-- Runs after supabase/migrations/20261206_chat_histories_unique_conversation.sql. The app's upsert on
-- (user_id, issue_key) must update the one conversation rather than fail or add a second row.
INSERT INTO auth.users(id) VALUES('00000000-0000-4000-8000-0000000000c1') ON CONFLICT DO NOTHING;
INSERT INTO chat_histories(user_id, issue_key, messages, is_read)
  VALUES('00000000-0000-4000-8000-0000000000c1', 'anxious', '[{"role":"user","content":"Hi"}]', false)
  ON CONFLICT (user_id, issue_key) DO UPDATE SET messages = EXCLUDED.messages;
INSERT INTO chat_histories(user_id, issue_key, messages, is_read)
  VALUES('00000000-0000-4000-8000-0000000000c1', 'anxious', '[{"role":"user","content":"Hi"},{"role":"assistant","content":"Hello"}]', false)
  ON CONFLICT (user_id, issue_key) DO UPDATE SET messages = EXCLUDED.messages;
SELECT public.assert_true(
  (SELECT count(*) = 1 FROM chat_histories WHERE user_id = '00000000-0000-4000-8000-0000000000c1')
  AND (SELECT jsonb_array_length(messages) = 2 FROM chat_histories WHERE user_id = '00000000-0000-4000-8000-0000000000c1'),
  'a saved conversation is updated in place');
