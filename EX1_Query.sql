 SELECT c.course_name, AVG(m.mark_obtained) AS avg_score
 FROM mark m JOIN exam e
 ON m.exam_id = e.exam_id
 JOIN course c ON e.course_id = c.course_id
 GROUP BY c.course_name
 ORDER BY avg_score ASC;