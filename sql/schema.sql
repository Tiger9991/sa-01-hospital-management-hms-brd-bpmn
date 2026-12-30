-- Hospital Management System (HMS) — End-to-End BRD, FRD & BPMN 2.0
CREATE TABLE ClinicalEncounter (
  EncounterID BIGINT PRIMARY KEY,
  PatientID BIGINT NOT NULL,
  DepartmentCode VARCHAR(16) NOT NULL,
  EncounterStatus VARCHAR(24) NOT NULL,
  CreatedAt DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME()
);
