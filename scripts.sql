with 
nezarahovano as (
    select 
    	studentid,
    	courseid,
    	score
    from 
    	grades
    where 
    	score < 59.50
),
zarahovano as (
    select 
    	studentid,
    	courseid,
    	score
    from 
    	grades
    where 
    	score >= 59.50 and 
    	score <= 70
),
normisy as (
    select 
    	studentid,
    	courseid,
    	score
    from grades
    where 
    	score > 70 and 
    	score < 90
),
kryti as (
    select 
    	studentid,
    	courseid,
    	score
    from 
    	grades
    where 
    	score >= 90
)

select 
    f.facultyname,
    'До відрахування (< 59.50)' as level,
    count(n.score) as total_exams,
    round(avg(n.score), 2) as average_score
from faculties f
join teachers t on f.facultyid = t.facultyid
join courses c on t.teacherid = c.teacherid
join nezarahovano n on c.courseid = n.courseid
join students s on n.studentid = s.studentid
group by f.facultyname

union all

select 
    f.facultyname,
    'Лиш би зараховано (від 59.50 до 70 балів)' as level,
    count(z.score) as total_exams,
    round(avg(z.score), 2) as average_score
from faculties f
join teachers t on f.facultyid = t.facultyid
join courses c on t.teacherid = c.teacherid
join zarahovano z on c.courseid = z.courseid
join students s on z.studentid = s.studentid
group by f.facultyname

union all

select 
    f.facultyname,
    'Норміси (від 70 до 90 балів)' as level,
    count(nm.score) as total_exams,
    round(avg(nm.score), 2) as average_score
from faculties f
join teachers t on f.facultyid = t.facultyid
join courses c on t.teacherid = c.teacherid
join normisy nm on c.courseid = nm.courseid
join students s on nm.studentid = s.studentid
group by f.facultyname

union all

select 
    f.facultyname,
    'Відмінники (від 90 балів)' as level,
    count(k.score) as total_exams,
    round(avg(k.score), 2) as average_score
from faculties f
join teachers t on f.facultyid = t.facultyid
join courses c on t.teacherid = c.teacherid
join kryti k on c.courseid = k.courseid
join students s on k.studentid = s.studentid
group by f.facultyname

order by 
	facultyname, 
	average_score desc;