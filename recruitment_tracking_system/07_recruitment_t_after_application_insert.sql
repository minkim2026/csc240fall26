-- ==============================
-- 7. Triggers
-- ==============================

use recruitment;

delimiter //

create trigger t_after_application_insert
after insert on application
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
		new.application_id,
        'INSERT',
        current_user(),
        null,
        new.status
	);
    end //
    delimiter ;