-- ==============================
-- 4. Views
-- ==============================

use recruitment;

create view v_application_details as
select
    a.application_id,
    
    ap.applicant_id,
    concat(ap.first_name, ' ', ap.last_name) as applicant_name,
    ap.email,
    ap.phone,
    
    j.job_id,
    j.title as job_title,
    j.department,
    
    a.application_date,
    a.status as application_status,
    
    i.interview_id,
    i.interview_datetime,
    i.result as interview_result
    
from application a
inner join applicant ap
    on a.applicant_id = ap.applicant_id
inner join job j
    on a.job_id = j.job_id
left join interview i
	on a.application_id = i.application_id;