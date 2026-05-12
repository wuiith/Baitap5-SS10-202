create database bt5_ss10;
use bt5_ss10;

-- 1. khởi tạo cấu trúc bảng cho hai chi nhánh
drop table if exists records_north;
create table records_north (
    record_id int primary key,
    patient_name varchar(100),
    diagnosis varchar(255),
    record_date date
);

drop table if exists records_south;
create table records_south (
    record_id int primary key,
    patient_name varchar(100),
    diagnosis varchar(255),
    record_date date
);

-- 2. chèn dữ liệu mẫu (bao gồm trường hợp trùng id để kiểm tra)
insert into records_north values (1, 'nguyễn văn bắc', 'viêm họng', '2024-05-10');
insert into records_north values (2, 'trần thị thảo', 'sốt xuất huyết', '2024-05-11');

insert into records_south values (1, 'lê văn nam', 'đau dạ dày', '2024-05-12'); -- trùng id 1 với miền bắc
insert into records_south values (3, 'phạm minh tuấn', 'viêm xoang', '2024-05-13');

-- 3. xây dựng view "ảo hóa" dữ liệu toàn quốc
drop view if exists national_record_view;

create view national_record_view as
-- lấy dữ liệu miền bắc và gắn nhãn 'north'
select 
    record_id, 
    patient_name, 
    diagnosis, 
    record_date, 
    'north' as branch_name -- cột ảo định danh chi nhánh
from records_north

union all -- gộp dữ liệu không loại bỏ trùng lặp

-- lấy dữ liệu miền nam và gắn nhãn 'south'
select 
    record_id, 
    patient_name, 
    diagnosis, 
    record_date, 
    'south' as branch_name -- cột ảo định danh chi nhánh
from records_south;

-- 4. kiểm tra kết quả
-- tra cứu toàn quốc
select * from national_record_view;

-- tra cứu riêng một bệnh nhân có id trùng (id = 1)
-- kết quả sẽ hiển thị 2 dòng: 1 từ north và 1 từ south
select * from national_record_view where record_id = 1;