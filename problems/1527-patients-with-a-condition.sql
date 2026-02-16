-- problem: 1527 patients with a condition 
-- difficulty: easy
-- studysets: top-sql-50
-- url: https://leetcode.com/problems/patients-with-a-condition/
-- tags: filtering, string-matching, like-operator
select
    patient_id,
    patient_name,
    conditions
from
    Patients
where
    conditions like 'DIAB1%'
    or conditions like '% DIAB1%'