-- ==============================
-- 2. Sample Data
-- ==============================

use recruitment;

insert into `job`
(`title`, `department`, `description`, `posting_date`, `closing_date`, `is_active`)
values
('Software Engineer', 'IT', 'Develop and maintain software applications',
 '2026-11-01', '2027-01-31', TRUE),
 
('Data Analyst', 'Data Science', 'Analyze business data and create reports',
 '2026-11-01', '2027-01-31', TRUE),

('HR Specialist', 'Human Resources', 'Manage recruitment and employee relations',
 '2026-11-01', '2027-01-31', TRUE);


insert into `applicant`
(`first_name`, `last_name`, `email`, `phone`)
values
('Olivia', 'Johnson', 'olivia@email.com', '617-1111-1111'),

('Emma', 'Brown', 'emma@email.com', '617-2222-2222'),

('Liam', 'Williams', 'liam@email.com', '617-3333-3333'),

('Noah', 'Davis', 'noah@email.com', '617-4444-4444');


insert into `application`
(`applicant_id`, `job_id`, `application_date`, `status`)
values
(1, 1, '2026-11-05', 'Accepted'),
(2, 1, '2026-11-07', 'Rejected'),
(3, 2, '2026-11-25', 'Interview'),
(4, 3, '2026-11-27', 'Applied');


insert into `interview`
(`application_id`, `interview_datetime`, `result`)
values
(1, '2026-11-15 14:00:00', 'Passed'),
(2, '2026-11-17 10:00:00', 'Failed'),
(3, '2026-12-01 10:00:00', 'Pending');
