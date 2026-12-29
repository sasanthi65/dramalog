-- Replace the UUID below with the user_id for the dramas to update.
WITH requested_order(title, watch_order) AS (
  VALUES
    ('Dear X', 1),
    ('Teach You a Lesson', 2),
    ('See You at Work Tomorrow', 3),
    ('My Royal Nemesis', 4),
    ('Remarried Empress', 5),
    ('Love in Disguise', 6),
    ('Study Group', 7)
)
UPDATE public.dramas AS drama
SET watch_order = requested_order.watch_order
FROM requested_order
WHERE drama.title ILIKE '%' || requested_order.title || '%'
  AND drama.user_id = 'REPLACE_WITH_YOUR_USER_UUID'::uuid
  AND COALESCE(
    NULLIF(LEFT(drama.completed_at::text, 4), ''),
    NULLIF(LEFT(drama.year_watched::text, 4), ''),
    NULLIF(LEFT(drama.year_released::text, 4), '')
  ) = '2026'
RETURNING drama.title, drama.watch_order;
