USE HeartDiseaseDB;
GO

IF OBJECT_ID('dbo.Treatment', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Treatment (
        TreatmentID INT IDENTITY(1,1) PRIMARY KEY,
        PatientID INT NOT NULL,
        DoctorID INT NULL,
        TreatmentDetails NVARCHAR(1000) NOT NULL,
        TreatmentDate DATE DEFAULT CAST(GETDATE() AS DATE),

        CONSTRAINT FK_Treatment_Patient
        FOREIGN KEY (PatientID) REFERENCES dbo.Patient(PatientID),

        CONSTRAINT FK_Treatment_Doctor
        FOREIGN KEY (DoctorID) REFERENCES dbo.Doctor(DoctorID)
    );
END;
GO

IF OBJECT_ID('dbo.Recovery', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Recovery (
        RecoveryID INT IDENTITY(1,1) PRIMARY KEY,
        PatientID INT NOT NULL,
        TreatmentID INT NULL,
        RecoveryNotes NVARCHAR(1000),
        FollowUpDate DATE,

        CONSTRAINT FK_Recovery_Patient
        FOREIGN KEY (PatientID) REFERENCES dbo.Patient(PatientID),

        CONSTRAINT FK_Recovery_Treatment
        FOREIGN KEY (TreatmentID) REFERENCES dbo.Treatment(TreatmentID)
    );
END;
GO