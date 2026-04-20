SELECT
    ps.PatientId
    , ps.AdmittedDate 
    , ps.DischargeDate
    , DATEADD(WEEK,-2,ps.AdmittedDate) AS ReminderDate
    , DATEADD(MONTH, 3,ps.DischargeDate) AS AppointmentDate
    , DATEDIFF(DAY, ps.AdmittedDate, ps.DischargeDate) AS LengthOfStay
    , ps.Hospital
    , ps.Ward
    , ps.tariff
FROM
    patientStay ps
WHERE ps.Hospital IN ('Kingston', 'PRUH')
    AND ps.ward LIKE '%surgery'
    AND ps.AdmittedDate BETWEEN '2024-02-27' AND '2024-03-01'
ORDER BY ps.AdmittedDate ASC, ps.DischargeDate ASC

SELECT TOP(5)
    ps.Hospital
    , ps.ward
    , COUNT(*) AS NumberOfPatients
    , SUM(ps.tariff) AS TotalTariff
    , AVG(ps.tariff) AS AverageTariff
FROM
    PatientStay ps
GROUP BY ps.Hospital, ps.ward
ORDER BY TotalTariff deSC

SELECT
    ps.PatientId
    , ps.AdmittedDate
    , ps.Hospital
    , h.hospital
    , h.HospitalType
    , h.Reach
    , h.HospitalSize
FROM PatientStay ps LEFT JOIN DimHospitalBad h ON ps.hospital = h.hospital


