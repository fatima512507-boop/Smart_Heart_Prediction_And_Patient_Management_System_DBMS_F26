USE HeartDiseaseDB;
GO

CREATE OR ALTER VIEW vw_PatientAppointmentDetails
AS
SELECT
    a.AppointmentID,
    p.PatientID,
    p.FullName AS PatientName,
    d.DoctorID,
    d.DoctorName,
    a.AppointmentDate,
    a.Notes
FROM Appointment AS a
INNER JOIN Patient AS p ON p.PatientID = a.PatientID
LEFT JOIN Doctor AS d ON d.DoctorID = a.DoctorID;
GO

CREATE OR ALTER VIEW vw_PatientPredictionHistory
AS
SELECT
    pr.PredictionID,
    p.PatientID,
    p.FullName AS PatientName,
    pr.PredictionResult,
    pr.Probability,
    pr.CreatedAt
FROM Prediction AS pr
INNER JOIN Patient AS p ON p.PatientID = pr.PatientID;
GO

CREATE OR ALTER PROCEDURE usp_GetPatientOverview
    @PatientID INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT
        p.PatientID,
        p.FullName,
        p.Age,
        p.Gender,
        p.Phone,
        (SELECT COUNT(*) FROM Appointment a WHERE a.PatientID = p.PatientID) AS AppointmentCount,
        (SELECT COUNT(*) FROM Prediction pr WHERE pr.PatientID = p.PatientID) AS PredictionCount,
        (SELECT COUNT(*) FROM Treatment t WHERE t.PatientID = p.PatientID) AS TreatmentCount,
        (SELECT COUNT(*) FROM Recovery r WHERE r.PatientID = p.PatientID) AS RecoveryCount
    FROM Patient AS p
    WHERE p.PatientID = @PatientID;
END;
GO


SELECT name, type_desc
FROM sys.objects
WHERE type IN ('V', 'P')
ORDER BY type_desc, name;