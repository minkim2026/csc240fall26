-- ==============================
-- 7. Triggers
-- ==============================

use recruitment;

delimiter //

create trigger t_after_application_delete
after delete on application
for each row
begin
	insert into application_status_history (
		application_id,
		action,
		event_user,
		old_status,
		new_status
	)
	values (
		old.application_id,
		'DELETE',
		current_user(),
		old.status,
		null
	);
end //
delimiter ;