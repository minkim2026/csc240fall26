-- ==============================
-- 7. Triggers
-- ==============================

use recruitment;

delimiter //

create trigger t_after_interview_insert
after insert on interview
for each row
begin
	update application
    set status = 'Interview'
    where application_id = new.application_id
		and status in ('Applied', 'Interview');
end //

delimiter ;