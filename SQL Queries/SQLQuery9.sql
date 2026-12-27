USE HeartDiseaseDB;
GO

SELECT
    d.DoctorName,
    COUNT(a.AppointmentID) AS TotalAppointments
FROM Doctor AS d
LEFT JOIN Appointment AS a
    ON d.DoctorID = a.DoctorID
GROUP BY d.DoctorName;
GO


SELECT
    d.DoctorName,
    COUNT(a.AppointmentID) AS TotalAppointments
FROM Doctor AS d
INNER JOIN Appointment AS a
    ON d.DoctorID = a.DoctorID
GROUP BY d.DoctorName
HAVING COUNT(a.AppointmentID) >= 1;
GO

