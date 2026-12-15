-- ==============================
-- 8. Permissions
-- ==============================

use recruitment;

-- create users
create user if not exists 'recruitment_admin'@'localhost'
identified by 'password123';

create user if not exists 'recruiter_user'@'localhost'
identified by 'password123';

create user if not exists 'recruitment_viewer'@'localhost'
identified by 'password123';

-- admin permissions
grant all privileges
on recruitment.*
to 'recruitment_admin'@'localhost';

-- recruiter permissions
grant select, insert, update
on recruitment.job
to 'recruiter_user'@'localhost';

grant select, insert, update
on recruitment.applicant
to 'recruiter_user'@'localhost';

grant select
on recruitment.application
to 'recruiter_user'@'localhost';

grant select
on recruitment.interview
to 'recruiter_user'@'localhost';

grant select
on recruitment.application_status_history
to 'recruiter_user'@'localhost';

grant execute
on procedure recruitment.p_create_job_posting
to 'recruiter_user'@'localhost';

grant execute
on procedure recruitment.p_record_job_application
to 'recruiter_user'@'localhost';

grant execute
on procedure recruitment.p_schedule_interview
to 'recruiter_user'@'localhost';

grant execute
on function recruitment.f_get_application_count_by_job
to 'recruiter_user'@'localhost';

grant execute
on function recruitment.f_get_job_count_by_department
to 'recruiter_user'@'localhost';

grant select
on recruitment.v_application_details
to 'recruiter_user'@'localhost';

grant select
on recruitment.v_application_summary
to 'recruiter_user'@'localhost';

-- viewer permissions
grant select
on recruitment.v_application_details
to 'recruitment_viewer'@'localhost';

grant select
on recruitment.v_application_summary
to 'recruitment_viewer'@'localhost';
