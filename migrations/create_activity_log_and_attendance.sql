-- Run this SQL in Supabase SQL Editor (https://supabase.com/dashboard → SQL Editor)

-- 1. Create activity_log table
CREATE TABLE IF NOT EXISTS public.activity_log (
  id uuid DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id uuid REFERENCES auth.users(id) ON DELETE SET NULL,
  action text NOT NULL,
  details jsonb DEFAULT '{}'::jsonb,
  created_at timestamptz DEFAULT now()
);

-- 2. Add attended column to event_registrations
ALTER TABLE public.event_registrations
ADD COLUMN IF NOT EXISTS attended boolean DEFAULT false;

-- 3. RLS for activity_log
ALTER TABLE public.activity_log ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Authenticated users can insert activity logs"
ON public.activity_log FOR INSERT TO authenticated
WITH CHECK (true);

CREATE POLICY "Admins can read all activity logs"
ON public.activity_log FOR SELECT TO authenticated
USING (true);

-- 4. Allow authenticated users to update attendance on event_registrations
CREATE POLICY "Authenticated users can update attendance"
ON public.event_registrations FOR UPDATE TO authenticated
USING (true)
WITH CHECK (true);
