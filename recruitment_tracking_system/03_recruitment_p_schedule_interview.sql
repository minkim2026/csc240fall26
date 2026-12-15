-- ==============================
-- 3. Stored Procedures
-- ==============================

use recruitment;

delimiter //

create procedure p_schedule_interview(
    in p_application_id mediumint unsigned,
    in p_interview_datetime datetime
)
begin
	declare v_application_count int default 0;
    declare v_status varchar(20);
    
	-- validate interview datetime
    if p_interview_datetime is null
		or p_interview_datetime <= current_timestamp() then
        signal sqlstate '45000'
        set message_text = 'Interview date must be in the future.';
	end if;
    
    -- validate application
    select count(*)
    into v_application_count
    from application
    where application_id = p_application_id;
    
    if v_application_count = 0 then
		signal sqlstate '45000'
        set message_text = 'Application does not exist.';
	end if;
    
    -- get application status
    select status
    into v_status
    from application
    where application_id = p_application_id;
    
    if v_status not in ('Applied', 'Interview') then
		signal sqlstate '45000'
        set message_text = 'Application is not eligible for interview.';
	end if;
    
    -- prevent duplicate interview schedule
    if exists (
		select 1
        from interview
        where application_id = p_application_id
			and interview_datetime = p_interview_datetime
		) then
        signal sqlstate '45000'
        set message_text = 'Duplicate interview schedule.';
	end if;
    
    -- insert interview schedule
	insert into interview (
        application_id,
        interview_datetime
    )
    values (
        p_application_id,
        p_interview_datetime
    );
    
    -- return new interview ID
    select last_insert_id() as new_interview_id;
end //
delimiter ;