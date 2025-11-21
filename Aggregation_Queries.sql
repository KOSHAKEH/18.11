USE Academy;
GO

SELECT COUNT(*) AS [Количество преподавателей]
FROM Teachers t
JOIN Departments d ON t.DepartmentId = d.Id
WHERE d.Name = 'Software Development';

SELECT COUNT(*) AS [Лекций у Dave McQueen]
FROM Lectures l
JOIN Teachers t ON l.TeacherId = t.Id
WHERE t.Name = 'Dave' AND t.Surname = 'McQueen';

SELECT COUNT(*) AS [Занятий в D201]
FROM Lectures l
WHERE l.LectureRoom = 'D201';

SELECT LectureRoom AS [Аудитория], COUNT(*) AS [Количество лекций]
FROM Lectures
GROUP BY LectureRoom
ORDER BY [Количество лекций] DESC;

SELECT SUM(g.StudentsCount) AS [Студентов у Jack Underhill]
FROM Lectures l
JOIN Teachers t ON l.TeacherId = t.Id
JOIN Groups g ON l.GroupId = g.Id
WHERE t.Name = 'Jack' AND t.Surname = 'Underhill';

SELECT AVG(t.Salary) AS [Средняя ставка на Computer Science]
FROM Teachers t
JOIN Departments d ON t.DepartmentId = d.Id
JOIN Faculties f ON d.FacultyId = f.Id
WHERE f.Name = 'Computer Science';

SELECT 
    MIN(StudentsCount) AS [Минимум студентов],
    MAX(StudentsCount) AS [Максимум студентов]
FROM Groups;

SELECT AVG(Financing) AS [Среднее финансирование кафедр]
FROM Departments;

SELECT 
    t.Name + ' ' + t.Surname AS [Преподаватель],
    COUNT(DISTINCT l.SubjectId) AS [Количество дисциплин]
FROM Teachers t
LEFT JOIN Lectures l ON t.Id = l.TeacherId
GROUP BY t.Id, t.Name, t.Surname
ORDER BY [Количество дисциплин] DESC;

SELECT 
    DayOfWeek AS [День недели],
    COUNT(*) AS [Количество лекций]
FROM Schedule
GROUP BY DayOfWeek
ORDER BY 
    CASE DayOfWeek
        WHEN 'Monday' THEN 1
        WHEN 'Tuesday' THEN 2
        WHEN 'Wednesday' THEN 3
        WHEN 'Thursday' THEN 4
        WHEN 'Friday' THEN 5
        WHEN 'Saturday' THEN 6
        WHEN 'Sunday' THEN 7
    END;

SELECT 
    l.LectureRoom AS [Аудитория],
    COUNT(DISTINCT d.Id) AS [Количество кафедр]
FROM Lectures l
JOIN Teachers t ON l.TeacherId = t.Id
JOIN Departments d ON t.DepartmentId = d.Id
GROUP BY l.LectureRoom
ORDER BY [Количество кафедр] DESC;

SELECT 
    f.Name AS [Факультет],
    COUNT(DISTINCT l.SubjectId) AS [Количество дисциплин]
FROM Faculties f
JOIN Groups g ON g.FacultyId = f.Id
JOIN Lectures l ON l.GroupId = g.Id
GROUP BY f.Name;

SELECT 
    t.Name + ' ' + t.Surname AS [Преподаватель],
    l.LectureRoom AS [Аудитория],
    COUNT(*) AS [Количество лекций]
FROM Lectures l
JOIN Teachers t ON l.TeacherId = t.Id
GROUP BY t.Name, t.Surname, l.LectureRoom
ORDER BY [Количество лекций] DESC;

PRINT 'Все 13 запросов из Домашнего задания №5 выполнены успешно!';