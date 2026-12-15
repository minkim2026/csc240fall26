-- ==============================
-- 4. Functions
-- ==============================

use recruitment;

delimiter //

create function f_get_job_count_by_department(
    p_department varchar(50)
)
returns int
reads sql data
begin
    declare v_job_count int default 0;
    
    -- get job count
    select count(*)
    into v_job_count
    from job
    where department = p_department;
    
    return v_job_count;
end //
delimiter ;