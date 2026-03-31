-- Add Top Events (Sponsored) columns to events table
-- Run this migration to enable the Top Events feature

-- Add is_sponsored column (boolean, default false)
ALTER TABLE public.events
  ADD COLUMN IF NOT EXISTS is_sponsored BOOLEAN DEFAULT false;

-- Add priority column (integer, default 0)
-- Higher priority = shown first in Top Events section
ALTER TABLE public.events
  ADD COLUMN IF NOT EXISTS priority INTEGER DEFAULT 0;

-- Create index for faster queries on sponsored events
CREATE INDEX IF NOT EXISTS idx_events_sponsored_priority
  ON public.events (is_sponsored DESC, priority DESC)
  WHERE is_sponsored = true;

-- Optional: Update RLS policies if needed (uncomment if you have RLS enabled)
-- This allows reading is_sponsored and priority for all authenticated users
-- ALTER POLICY "Enable read access for all users" ON public.events
--   USING (true);

COMMENT ON COLUMN public.events.is_sponsored IS 'Whether this event is a Top/Sponsored event (shown in featured section)';
COMMENT ON COLUMN public.events.priority IS 'Display priority for sponsored events (1-10, higher = shown first)';
