
-- Smart Home Energy Usage Monitoring System

CREATE TABLE Rooms (
    RoomID INT PRIMARY KEY,
    RoomName VARCHAR(50)
);

CREATE TABLE Devices (
    DeviceID INT PRIMARY KEY,
    DeviceName VARCHAR(50),
    RoomID INT,
    Wattage INT,
    FOREIGN KEY (RoomID) REFERENCES Rooms(RoomID)
);

CREATE TABLE EnergyUsage (
    LogID INT PRIMARY KEY,
    DeviceID INT,
    UsageTime DATETIME,
    UnitsConsumed FLOAT,
    FOREIGN KEY (DeviceID) REFERENCES Devices(DeviceID)
);

INSERT INTO Rooms VALUES
(1, 'Living Room'),
(2, 'Bedroom'),
(3, 'Kitchen');

INSERT INTO Devices VALUES
(1, 'Smart TV', 1, 150),
(2, 'Air Conditioner', 1, 1200),
(3, 'Refrigerator', 3, 300),
(4, 'Ceiling Fan', 2, 70);

INSERT INTO EnergyUsage VALUES
(101, 1, '2025-02-10 10:00:00', 0.3),
(102, 2, '2025-02-10 10:00:00', 1.2),
(103, 3, '2025-02-10 10:00:00', 0.6),
(104, 4, '2025-02-10 10:00:00', 0.2),
(105, 2, '2025-02-10 11:00:00', 1.5),
(106, 3, '2025-02-10 11:00:00', 0.6);
