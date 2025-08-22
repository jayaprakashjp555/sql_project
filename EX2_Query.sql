WITH RankedMarks AS (
  SELECT
    m.student_id,
    m.mark_obtained,
    e.course_id,
    ROW_NUMBER() OVER (PARTITION BY m.student_id ORDER BY e.exam_date DESC) AS rn
  FROM mark m
  JOIN exam e ON m.exam_id = e.exam_id
)
SELECT
  s.student_name,
  MAX(CASE WHEN rn = 1 THEN mark_obtained END) AS latest_score,
  MAX(CASE WHEN rn = 2 THEN mark_obtained END) AS previous_score,
  CASE
    WHEN MAX(CASE WHEN rn = 1 THEN mark_obtained END) > MAX(CASE WHEN rn = 2 THEN mark_obtained END)
         THEN 'Improving'
    WHEN MAX(CASE WHEN rn = 1 THEN mark_obtained END) < MAX(CASE WHEN rn = 2 THEN mark_obtained END)
         THEN 'Declining'
    ELSE 'No Change'
  END AS performance_trend
FROM RankedMarks rm
JOIN student s ON rm.student_id = s.student_id
GROUP BY s.student_name
/
