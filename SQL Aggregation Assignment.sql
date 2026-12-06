use sql_practice;

# A- Basic Questions:

# 1- Query the total number of records.
select count(recordid) as total_records from student_grades_assignment;

# 2- Query the average grade of all students.
select avg(grade) as average_grade from student_grades_assignment;

# 3- Query the highest grade obtained.
select max(grade) as highest_grade from student_grades_assignment;

# 4- Query the lowest grade obtained.
select min(grade) as lowest_grade from student_grades_assignment;

# 5- Query the number of distinct students.
select count(distinct StudentID)  as students from student_grades_assignment;

# 6- Query the average grade for each course.
select CourseID, avg(grade) as average_grade from student_grades_assignment
group by CourseID;

# 7- Query the number of students in each department.
select department, count(distinct studentid) as students from student_grades_assignment
group by Department;

# 8- Query the maximum grade for each course.
select courseid, max(grade) as max_grade from student_grades_assignment
group by courseid;

# 9- Query the minimum grade for each department.
select department, min(grade) as min_grade from student_grades_assignment
group by department;	

# 10- Query the number of courses taken by each student.
select studentid, count(distinct courseid) as courses from student_grades_assignment
group by studentid;

# B- Intermediate Questions:

# 11- Query courses where the average grade is greater than 75.
select courseid, avg(grade) as average_grade from student_grades_assignment
group by courseid
having average_grade > 75;

# 12- Query students who have taken more than 3 courses.
select studentid, count(distinct CourseID) as courses from student_grades_assignment
group by StudentID
having courses > 3;

# 13- Query departments where the average grade is less than 65.
select Department, avg(Grade) as average_grade from student_grades_assignment
group by Department
having average_grade < 65;

# 14- Query students whose maximum grade is 100.
select StudentID, max(grade) as grade from student_grades_assignment
group by StudentID
having grade = 100;

# 15- Query courses that have been taken by at least 20 students.
select courseid, count(distinct StudentID) as students from student_grades_assignment
group by CourseID
having students >= 20;

# C- Advanced Questions:

# 16- Query students who have taken at least 4 courses and whose average grade is greater than 80.
select StudentID, count(distinct courseid) as courses , avg(grade) as average_grade from student_grades_assignment
group by StudentID
having courses >= 4 and average_grade > 80;

# 17- Query departments where the maximum grade is at least twice the average grade.
select Department, max(grade) as max_grade, avg(grade) as average_grade from student_grades_assignment
group by Department
having max_grade >= average_grade * 2;

# 18- Query courses whose average grade is higher than the overall average grade.
select 
	courseid, 
    avg(grade) as course_average_grade, 
	(select avg(grade) from student_grades_assignment) as overall_average_grade 
from 
	student_grades_assignment
group by 
	courseid
having 
	course_average_grade > overall_average_grade;

# 19- Query students whose lowest grade is greater than 70.
select studentid, min(grade) as min_grade from student_grades_assignment
group by StudentID
having min_grade > 70;

# 20- Query students whose lowest grade is greater than 70.
select studentid, min(grade) as min_grade from student_grades_assignment
group by StudentID
having min_grade > 70;


