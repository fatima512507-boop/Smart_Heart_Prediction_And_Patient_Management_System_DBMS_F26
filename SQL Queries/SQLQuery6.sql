USE HeartDiseaseDB;
GO

SELECT * FROM Patient;
GO


INSERT INTO Patient (FullName, Age, Gender, Phone)
VALUES ('Ali Hassan', 45, 'Male', '03001234567');
GO

SELECT * FROM Patient;
GO

UPDATE Patient
SET Age = 46
WHERE FullName = 'Ali Hassan'
AND Phone = '03001234567';

SELECT * FROM Patient;
GO

DELETE FROM Patient
WHERE FullName = 'Ali Ahmed'
AND Phone = '03001234567';

SELECT * FROM Patient;
GO

DELETE FROM Patient
WHERE FullName = 'Ali Hassan'
AND Phone = '03001234567';

SELECT * FROM Patient;
GO