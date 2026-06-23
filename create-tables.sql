create table Faculties (
    FacultyID int primary key,
    FacultyName varchar(100) not null
);

create table Students (
    StudentID int primary key,
    StudentName varchar(100) not null,
    EnrollmentYear int
);

create table Teachers (
    TeacherID int primary key,
    TeacherName varchar(100) not null,
    FacultyID int,
    foreign key (FacultyID) references Faculties(FacultyID)
);

create table Courses (
    CourseID int primary key,
    CourseName varchar(100) not null,
    Credits int,
    TeacherID int,
    foreign key (TeacherID) references Teachers(TeacherID)
);

create table Grades (
    GradeID int primary key,
    StudentID int,
    CourseID int,
    Score decimal(5, 2),
    GradeDate date,
    foreign key (StudentID) references Students(StudentID),
    foreign key (CourseID) references Courses(CourseID)
);