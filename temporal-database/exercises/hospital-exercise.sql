create database hospital;

create table patients(
    cpf varchar(14) primary key,
    name varchar(100) not null,
    address varchar(200),
    birth_date date,
    SysStartTime datetime2 generated always as row start not null,
    SysEndTime datetime2 generated always as row end not null,
    period for system_time (SysStartTime, SysEndTime)
)  
with (SYSTEM_VERSIONING = on (history_table = dbo.patientsHistory));

create table doctors(
    cpf varchar(14) primary key,
    name varchar(100) not null,
    address varchar(200),
    birth_date date,
    crm varchar(20) not null,
    specialty varchar(100),
    position varchar(50),
    salary decimal(10,2),
    SysStartTime datetime2 generated always as row start not null,
    SysEndTime datetime2 generated always as row end not null,
    period for system_time (SysStartTime, SysEndTime)
)  
with (SYSTEM_VERSIONING = on (history_table = dbo.doctorsHistory));

create table exams(
    exam_code int primary key,
    name varchar(20) not null,
    type varchar(20)
);

create table appointment(
    id int primary key identity,
    FK_patientCPF varchar(14),
    foreign key (FK_patientCPF) references patients(cpf),
    FK_doctorCPF varchar(14),
    foreign key (FK_doctorCPF) references doctors(cpf),
    exams_requested datetime2,
    SysStartTime datetime2 generated always as row start not null,
    SysEndTime datetime2 generated always as row end not null,
    period for system_time (SysStartTime, SysEndTime)
)  
with (SYSTEM_VERSIONING = on (history_table = dbo.appointmentHistory));

-- populate the database
insert into patients (cpf, name, address, birth_date)
values
('12345678901', 'Ana Silva', 'Flower Street, 100', '1985-03-15'),
('23456789012', 'Bruno Souza', 'Brazil Ave, 200', '1990-07-22'),
('34567890123', 'Carla Mendes', 'Sun Street, 300', '1978-11-05'),
('45678901234', 'Daniel Lima', 'Central Square, 400', '2000-01-30'),
('56789012345', 'Elisa Rocha', 'Green Street, 500', '1995-09-12');

insert into doctors (cpf, name, address, birth_date, crm, specialty, position, salary)
values
('11111111111', 'Dr. João Pereira', 'Blue Street, 10', '1970-05-20', 'CRM12345', 'Cardiology', 'Chief', 15000.00),
('22222222222', 'Dr. Maria Oliveira', 'Palm Ave, 50', '1982-08-14', 'CRM23456', 'Pediatrics', 'Doctor', 12000.00),
('33333333333', 'Dr. Pedro Santos', 'Orange Tree Street, 80', '1975-12-01', 'CRM34567', 'Orthopedics', 'Doctor', 11000.00),
('44444444444', 'Dr. Fernanda Costa', 'Central Ave, 120', '1988-03-09', 'CRM45678', 'Dermatology', 'Doctor', 13000.00),
('55555555555', 'Dr. Lucas Almeida', 'New Street, 200', '1992-06-25', 'CRM56789', 'Neurology', 'Doctor', 14000.00);

insert into exams (exam_code, name, type)
values
(1, 'Blood Count', 'Blood'),
(2, 'X-Ray', 'Imaging'),
(3, 'Ultrasound', 'Imaging'),
(4, 'Electrocardiogram', 'Cardiac'),
(5, 'Urine', 'Laboratory');

insert into appointment (FK_patientCPF, FK_doctorCPF, exams_requested)
values
('12345678901', '11111111111', '2024-06-01 09:00:00'),
('23456789012', '22222222222', '2024-06-02 10:30:00'),
('34567890123', '33333333333', '2024-06-03 14:00:00'),
('45678901234', '44444444444', '2024-06-04 11:15:00'),
('56789012345', '55555555555', '2024-06-05 16:45:00');