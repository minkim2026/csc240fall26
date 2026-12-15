-- ==============================
-- 4. Views
-- ==============================

use recruitment;

create view v_application_summary as
select
    j.job_id,
    j.title as job_title,
    j.department,
    
    count(a.application_id) as total_applications,
    
    coalesce(sum(
		case
			when a.status = 'Applied' then 1
            else 0
		end
	), 0) as applied_count,
    
    coalesce(sum(
		case
			when a.status = 'Interview' then 1
            else 0
		end
	), 0) as interview_count,

    coalesce(sum(
		case
			when a.status = 'Accepted' then 1
            else 0
		end
	), 0) as accepted_count,
    
    coalesce(sum(
		case
			when a.status = 'Rejected' then 1
            else 0
		end
	), 0) as rejected_count
    
from job j

left join application a
	on j.job_id = a.job_id
    
group by
	j.job_id,
    j.title,
    j.department;