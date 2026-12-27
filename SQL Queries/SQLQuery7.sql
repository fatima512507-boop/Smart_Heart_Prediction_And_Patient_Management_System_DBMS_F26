USE HeartDiseaseDB;
GO

SELECT
    p.PatientID,
    p.FullName,
    d.DoctorName,
    a.AppointmentDate,
    a.Notes
FROM Patient AS p
INNER JOIN Appointment AS a
    ON p.PatientID = a.PatientID
INNER JOIN Doctor AS d
    ON a.DoctorID = d.DoctorID;
GO