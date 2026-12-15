-- ==============================
-- 3. Stored Procedures
-- ==============================

use recruitment;

delimiter //

create procedure p_record_job_application(
    in p_applicant_id mediumint unsigned,
    in p_job_id mediumint unsigned
)
begin
	declare v_applicant_count int default 0;
    declare v_job_count int default 0;
    
    -- validate applicant
    select count(*)
    into v_applicant_count
    from applicant
    where applicant_id = p_applicant_id;
    
    if v_applicant_count = 0 then
		signal sqlstate '45000'
        set message_text = 'Applicant does not exist.';
	end if;
    
    -- validate job posting
    select count(*)
    into v_job_count
    from job
    where job_id = p_job_id
		and is_active = true
        and posting_date <= current_date
        and (
			closing_date is null
            or closing_date >= current_date
		);
	  
    if v_job_count = 0 then
		signal sqlstate '45000'
        set message_text = 'Job posting is unavailable.';
	end if;
    
    -- prevent duplicate applications
    if exists (
		select 1
        from application
        where applicant_id = p_applicant_id
			and job_id = p_job_id
	) then
		signal sqlstate '45000'
        set message_text = 'Duplicate application.';
	end if;
    
    -- insert job application
    insert into application (
		applicant_id,
        job_id
	)
    values (
		p_applicant_id,
        p_job_id
	);
    
    -- return new application ID
    select last_insert_id() as new_application_id;
end //
delimiter ;