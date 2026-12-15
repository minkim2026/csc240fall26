-- ==============================
-- 4. Functions
-- ==============================

use recruitment;

delimiter //

create function f_get_application_count_by_job(
    p_job_id mediumint unsigned
)
returns int
reads sql data
begin
    declare v_application_count int default 0;
    
    -- get application count
    select count(*)
    into v_application_count
    from application
    where job_id = p_job_id;
    
    return v_application_count;
end //
delimiter ;