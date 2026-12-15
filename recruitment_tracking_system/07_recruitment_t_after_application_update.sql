-- ==============================
-- 7. Triggers
-- ==============================

use recruitment;

delimiter //

create trigger t_after_application_update
after update on application
for each row
begin
	if old.status <> new.status then
		insert into application_status_history (
			application_id,
			action,
			event_user,
			old_status,
			new_status
		)
		values (
			new.application_id,
			'UPDATE',
			current_user(),
			old.status,
			new.status
		);
    end if;
end //
delimiter ;