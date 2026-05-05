create database btthss10;
use btthss10;
create table patients (
    patient_id varchar(5) primary key,
    full_name varchar(100) not null,
    admission_time datetime default current_timestamp
);

create table vitals_logs (
    log_id int auto_increment primary key,
    patient_id char(5),
    heart_rate int check (heart_rate > 0),
    blood_pressure varchar(10),
    record_time datetime default current_timestamp,
    foreign key (patient_id) references patients(patient_id)
);

insert into patients (patient_id, full_name)
values
    ('bn001', 'nobita'),
    ('bn002', 'nobsaygex'),
    ('bn003', 'lạnh vcl'),
    ('bn004', 'Vui vẻ'),
    ('bn005', 'NTN');

insert into vitals_logs (patient_id, heart_rate, blood_pressure)
values
    ('bn001', 122, '120/80'),
    ('bn002', 76, '125/82'),
    ('bn003', null, '150/95'),
    ('bn004', 70, '115/75'),
    ('bn005', null, '145/92');
create index idx_petien_record on vitals_logs(patient_id, record_time);

create view er_dashboard_view as
select 
    p.*,
    ifnull(v.heart_rate, 'pending') as heart_rate,
    v.blood_pressure,
    v.record_time,
    case
        when heart_rate > 120 or heart_rate < 50 then 'critical'
        else 'stable'
    end as urgency_level
from patients p
join vitals_logs v on v.patient_id = p.patient_id;

select * from er_dashboard_view;
-- thử update
update er_dashboard_view
set heart_rate = 80
where patient_id = 'bn001';

-- error code: 1348. column 'heart_rate' is not updatable

-- thử insert
insert into er_dashboard_view (patient_id, full_name)
value ('bn999', 'dick grayson');

-- error code: 1471. the target table er_dashboard_view of the insert is not insertable-into