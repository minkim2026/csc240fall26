/*
< Recruitment Tracking System >
1. Database Tables
  • job: job_id, title, department, description, posting_date, closing_date, is_active
  • applicant: applicant_id, first_name, last_name, email, phone
  • application: application_id, applicant_id, job_id, application_date, status(Applied, Interview, Accepted, Rejected)
  • interview: interview_id, application_id, interview_datetime, result(Pending, Passed, Failed)
2. Sample Data
3. Stored Procedures
  • p_create_job_posting()
  • p_record_job_application()
  • p_schedule_interview()
4. Functions
  • f_get_application_count_by_job()
  • f_get_job_count_by_department()
5. Views
  • v_application_details
  • v_application_summary
6. Log Tables
  • application_status_history
7. Triggers
  • t_after_application_insert
  • t_after_application_update
  • t_after_application_delete
  • t_after_interview_insert
8. Permissions
  • grant
9. Execution
*/

-- ==============================
-- 1. Database Tables
-- ==============================

create database if not exists recruitment;

use recruitment;

create table `job` (
	`job_id` mediumint unsigned primary key auto_increment,
    `title` varchar(100) not null,
    `department` varchar(50) not null,
    `description` varchar(500) not null,
    `posting_date` date not null default (current_date),
    `closing_date` date,
    `is_active` boolean not null default true,
    constraint chk_job_dates
    check (
		`closing_date` is null
        or `closing_date` >= `posting_date`
	),
	index idx_job_department (`department`)
);

create table `applicant` (
	`applicant_id` mediumint unsigned primary key auto_increment,
    `first_name` varchar(50) not null,
    `last_name` varchar(50) not null,
    `email` varchar(100) not null unique,
    `phone` varchar(20),
    index idx_applicant_name (`last_name`, `first_name`)
);

create table `application` (
	`application_id` mediumint unsigned primary key auto_increment,
    `applicant_id` mediumint unsigned not null,
    `job_id` mediumint unsigned not null,
    `application_date` date not null default (current_date),
    `status` enum('Applied', 'Interview', 'Accepted', 'Rejected') not null default 'Applied',
    constraint fk_application_applicant
    foreign key(`applicant_id`) references applicant(`applicant_id`),
    constraint fk_application_job
    foreign key(`job_id`) references job(`job_id`),
    constraint uq_applicant_job
    unique(`applicant_id`, `job_id`),
    index idx_application_job_status (`job_id`, `status`),
    index idx_application_date (`application_date`)
);

create table `interview` (
	`interview_id` mediumint unsigned primary key auto_increment,
    `application_id` mediumint unsigned not null,
    `interview_datetime` datetime not null,
    `result` enum('Pending', 'Passed', 'Failed') not null default 'Pending',
    constraint fk_interview_application
    foreign key(`application_id`) references application(`application_id`),
    constraint uq_interview_schedule
    unique(`application_id`, `interview_datetime`),
    index idx_interview_datetime (`interview_datetime`)
);
