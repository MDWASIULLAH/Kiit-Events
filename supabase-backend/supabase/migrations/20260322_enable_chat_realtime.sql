-- Enable Realtime for Chat Tables
-- Run this migration to fix real-time chat updates

-- Enable realtime for chat_messages table
ALTER PUBLICATION supabase_realtime ADD TABLE chat_messages;

-- Enable realtime for chat_message_reactions table
ALTER PUBLICATION supabase_realtime ADD TABLE chat_message_reactions;

-- Enable realtime for chat_room_members table
ALTER PUBLICATION supabase_realtime ADD TABLE chat_room_members;

-- NOTE: You can also enable this via Supabase Dashboard:
-- Database → Replication → Source → Enable realtime for these tables
