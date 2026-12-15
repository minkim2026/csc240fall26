-- ==============================
-- 6. Log Tables
-- ==============================

use recruitment;

create table `application_status_history` (
	`history_id` bigint unsigned primary key auto_increment,
    `application_id` mediumint unsigned not null,
    `action` enum('INSERT', 'UPDATE', 'DELETE') not null,
    `event_time` timestamp not null default current_timestamp,
    `event_user` varchar(288),
    `old_status` enum('Applied', 'Interview', 'Accepted', 'Rejected'),
    `new_status` enum('Applied', 'Interview', 'Accepted', 'Rejected'),
	index idx_history_application (`application_id`),
	index idx_history_event_time (`event_time`)    
);