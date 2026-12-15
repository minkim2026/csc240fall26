-- ==============================
-- 9. Execution
-- ==============================

use recruitment;

-- 1. check tables
show tables;

-- 2. check sample data
select * from job;
select * from applicant;
select * from application;
select * from interview;

-- 3. check procedures
show procedure status
where db = 'recruitment';

call p_create_job_posting(
	'Web Developer',
    'IT',
    'Develop and maintain web applications',
    '2026-11-01',
    '2027-01-31'
);

call p_record_job_application(2, 2);

call p_schedule_interview(4, '2026-12-22 10:00:00');

-- 4. check functions
show function status
where db = 'recruitment';

select f_get_application_count_by_job(1);

select f_get_job_count_by_department('IT');

-- 5. check views
show full tables
where table_type = 'VIEW';

select * from v_application_details;

select * from v_application_summary;

-- 6. check triggers
show triggers;

insert into application (
	applicant_id,
    job_id,
    application_date,
    status
)
values (
	1,
    3,
    current_date,
    'Applied'
);

update application
set status = 'Interview'
where application_id = 5;

delete from application
where application_id = 5;

insert into interview (
	application_id,
    interview_datetime,
    result
)
values (
	4,
    '2027-01-15 10:00:00',
    'Pending'
);

-- 7. check log tables
select *
from application_status_history
order by history_id desc;

-- 8. check permissions
select user, host
from mysql.user
where user in (
	'recruitment_admin',
    'recruiter_user',
    'recruitment_viewer'
);

show grants for 'recruitment_admin'@'localhost';
show grants for 'recruiter_user'@'localhost';
show grants for 'recruitment_viewer'@'localhost';
    
