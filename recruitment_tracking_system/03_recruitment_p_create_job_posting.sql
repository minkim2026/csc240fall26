-- ==============================
-- 3. Stored Procedures
-- ==============================

use recruitment;

delimiter //

create procedure p_create_job_posting(
    in p_title varchar(100),
    in p_department varchar(50),
    in p_description varchar(500),
    in p_posting_date date,
    in p_closing_date date
)
begin
	-- validate required fields
	if p_title is null or trim(p_title) = ''
		or p_department is null or trim(p_department) = ''
        or p_description is null or trim(p_description) ='' then
        signal sqlstate '45000'
        set message_text = 'Required fields cannot be empty.';
	end if;
    
    -- validate closing date
    if p_closing_date is not null
		and p_closing_date < coalesce(p_posting_date, current_date) then
        signal sqlstate '45000'
        set message_text = 'Closing date cannot be before posting date.';
	end if;
	
    -- insert job posting
    insert into `job` (
        `title`,
        `department`,
        `description`,
        `posting_date`,
        `closing_date`
    )
    values (
		trim(p_title),
        trim(p_department),
        trim(p_description),
        coalesce(p_posting_date, current_date),
        p_closing_date
	);
    
    -- return new job ID
    select last_insert_id() as new_job_id;
end //

delimiter ;