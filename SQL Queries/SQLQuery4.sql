USE HeartDiseaseDB;
GO


SELECT name, type_desc
FROM sys.objects
WHERE type IN ('V', 'P')
ORDER BY type_desc, name;