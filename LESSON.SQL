SELECT
    ps.PatientId
    , ps.AdmittedDate 
    , ps.DischargeDate
    , DATEADD(WEEK,-2,ps.AdmittedDate) AS ReminderDate
    , DATEADD(MONTH, 3,ps.DischargeDate) AS AppointmentDate
    , DATEDIFF(DAY, ps.AdmittedDate, ps.DischargeDate) AS LengthOfStay
    , ps.Hospital
    , ps.Ward
FROM
    patientStay ps
WHERE ps.Hospital IN ('Kingston', 'PRUH')
    AND ps.ward LIKE '%surgery'
    AND ps.AdmittedDate BETWEEN '2024-02-27' AND '2024-03-01'
ORDER BY ps.AdmittedDate ASC, ps.DischargeDate ASC
