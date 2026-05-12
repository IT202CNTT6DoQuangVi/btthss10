create database hospital_er;
use hospital_er;

create table Patients (
    Patient_ID char(5) primary key,
    Full_Name varchar(100) not null,
    Admission_Time datetime default current_timestamp
);

create table Vitals_Logs (
    Log_ID int auto_increment primary key,
    Patient_ID char(5),
    Heart_Rate int check(Heart_Rate > 0),
    Blood_Pressure varchar(20),
    Record_Time datetime default current_timestamp,

    foreign key (Patient_ID)
    references Patients(Patient_ID)
);

insert into Patients values
('BN001','Nguyen Van A',now()),
('BN002','Tran Thi B',now()),
('BN003','Le Van C',now());

insert into Vitals_Logs(Patient_ID,Heart_Rate,Blood_Pressure)
values
('BN001',135,'150/90'),
('BN001',128,'145/95'),
('BN002',75,'120/80');

CREATE VIEW ER_Dashboard_View AS

SELECT
    p.Patient_ID,
    p.Full_Name,

    CASE
        WHEN v.Heart_Rate IS NULL
        THEN 'Pending'
        ELSE v.Heart_Rate
    END Heart_Rate,

    CASE
        WHEN v.Blood_Pressure IS NULL
        THEN 'Pending'
        ELSE v.Blood_Pressure
    END Blood_Pressure,

    v.Record_Time,

    CASE
        WHEN v.Heart_Rate > 120 OR v.Heart_Rate < 50
        THEN 'CRITICAL'

        WHEN v.Heart_Rate IS NULL
        THEN 'Pending'

        ELSE 'STABLE'
    END Urgency_Level

FROM Patients p

LEFT JOIN Vitals_Logs v
ON p.Patient_ID = v.Patient_ID

AND v.Record_Time = (
    SELECT MAX(v2.Record_Time)
    FROM Vitals_Logs v2
    WHERE v2.Patient_ID = p.Patient_ID
);

SELECT * FROM ER_Dashboard_View;