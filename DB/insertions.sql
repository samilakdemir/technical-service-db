USE TechnicalServiceDB;
GO

-- =============================================
-- STEP 1: Populate Customer Table (Prerequisite)
-- =============================================
-- We need these IDs to exist before creating CallRecords.
INSERT INTO Customer (Name, Phone, Email, Address) VALUES
('Ahmet Yilmaz', '5551010001', 'ahmet.y@mail.com', 'Kadikoy, Istanbul'),
('Ayse Demir', '5551010002', 'ayse.d@mail.com', 'Besiktas, Istanbul'),
('Mehmet Kaya', '5551010003', 'mehmet.k@mail.com', 'Uskudar, Istanbul'),
('Fatma Celik', '5551010004', 'fatma.c@mail.com', 'Sisli, Istanbul'),
('Mustafa Ozturk', '5551010005', 'mustafa.o@mail.com', 'Maltepe, Istanbul'),
('Zeynep Aydin', '5551010006', 'zeynep.a@mail.com', 'Kartal, Istanbul'),
('Emre Yildiz', '5551010007', 'emre.y@mail.com', 'Pendik, Istanbul'),
('Burak Sahin', '5551010008', 'burak.s@mail.com', 'Fatih, Istanbul'),
('Elif Kara', '5551010009', 'elif.k@mail.com', 'Beyoglu, Istanbul'),
('Canan Koc', '5551010010', 'canan.k@mail.com', 'Sariyer, Istanbul'),
('Murat Arslan', '5551010011', 'murat.a@mail.com', 'Bakirkoy, Istanbul'),
('Esra Polat', '5551010012', 'esra.p@mail.com', 'Zeytinburnu, Istanbul'),
('Omer Turan', '5551010013', 'omer.t@mail.com', 'Bagcilar, Istanbul'),
('Selin Aksoy', '5551010014', 'selin.a@mail.com', 'Esenler, Istanbul'),
('Hakan Bozkurt', '5551010015', 'hakan.b@mail.com', 'Avcilar, Istanbul'),
('Derya Erdogan', '5551010016', 'derya.e@mail.com', 'Beylikduzu, Istanbul'),
('Tolga Gunes', '5551010017', 'tolga.g@mail.com', 'Kucukcekmece, Istanbul'),
('Ceren Yavuz', '5551010018', 'ceren.y@mail.com', 'Basaksehir, Istanbul'),
('Baris Kurt', '5551010019', 'baris.k@mail.com', 'Umraniye, Istanbul'),
('Gizem Tekin', '5551010020', 'gizem.t@mail.com', 'Atasehir, Istanbul'),
('Serkan Yilmaz', '5551010021', 'serkan.y@mail.com', 'Cekmekoy, Istanbul'),
('Bahar Kilic', '5551010022', 'bahar.k@mail.com', 'Sancaktepe, Istanbul'),
('Volkan Ozkan', '5551010023', 'volkan.o@mail.com', 'Sultanbeyli, Istanbul'),
('Pinar Aslan', '5551010024', 'pinar.a@mail.com', 'Tuzla, Istanbul'),
('Cemil Tas', '5551010025', 'cemil.t@mail.com', 'Silivri, Istanbul'),
('Leyla Unal', '5551010026', 'leyla.u@mail.com', 'Catalca, Istanbul'),
('Sinan Coskun', '5551010027', 'sinan.c@mail.com', 'Arnavutkoy, Istanbul'),
('Nilay Senturk', '5551010028', 'nilay.s@mail.com', 'Beykoz, Istanbul'),
('Onur Bulut', '5551010029', 'onur.b@mail.com', 'Sile, Istanbul'),
('Gamze Ucar', '5551010030', 'gamze.u@mail.com', 'Adalar, Istanbul');
GO

-- =============================================
-- STEP 2: Populate CallRecord Table
-- =============================================
-- Linking to CustomerIDs 1 through 30
INSERT INTO CallRecord (Token, Channel, CustomerID, Phone, CreationDate, Status, UpdateDate) VALUES
('TOKEN-1001', 'Phone', 1, '5551010001', '2025-10-01 09:00:00', 'Closed', '2025-10-01 09:15:00'),
('TOKEN-1002', 'Web', 2, '5551010002', '2025-10-01 09:30:00', 'Resolved', '2025-10-01 10:00:00'),
('TOKEN-1003', 'Email', 3, '5551010003', '2025-10-01 10:05:00', 'Pending', NULL),
('TOKEN-1004', 'Phone', 4, '5551010004', '2025-10-02 11:00:00', 'Closed', '2025-10-02 11:20:00'),
('TOKEN-1005', 'App', 5, '5551010005', '2025-10-02 12:45:00', 'Open', NULL),
('TOKEN-1006', 'Phone', 6, '5551010006', '2025-10-03 08:15:00', 'Resolved', '2025-10-03 09:00:00'),
('TOKEN-1007', 'Web', 7, '5551010007', '2025-10-03 14:20:00', 'Closed', '2025-10-03 14:50:00'),
('TOKEN-1008', 'Phone', 8, '5551010008', '2025-10-04 09:10:00', 'Pending', NULL),
('TOKEN-1009', 'Email', 9, '5551010009', '2025-10-04 16:00:00', 'Open', NULL),
('TOKEN-1010', 'Phone', 10, '5551010010', '2025-10-05 10:30:00', 'Resolved', '2025-10-05 11:00:00'),
('TOKEN-1011', 'Web', 11, '5551010011', '2025-10-05 13:45:00', 'Closed', '2025-10-05 14:00:00'),
('TOKEN-1012', 'Phone', 12, '5551010012', '2025-10-06 09:00:00', 'Open', NULL),
('TOKEN-1013', 'App', 13, '5551010013', '2025-10-06 11:15:00', 'Closed', '2025-10-06 11:30:00'),
('TOKEN-1014', 'Phone', 14, '5551010014', '2025-10-07 15:20:00', 'Pending', NULL),
('TOKEN-1015', 'Email', 15, '5551010015', '2025-10-07 16:50:00', 'Resolved', '2025-10-07 17:30:00'),
('TOKEN-1016', 'Web', 16, '5551010016', '2025-10-08 08:30:00', 'Closed', '2025-10-08 08:45:00'),
('TOKEN-1017', 'Phone', 17, '5551010017', '2025-10-08 10:40:00', 'Open', NULL),
('TOKEN-1018', 'Phone', 18, '5551010018', '2025-10-09 12:00:00', 'Resolved', '2025-10-09 13:00:00'),
('TOKEN-1019', 'App', 19, '5551010019', '2025-10-09 14:10:00', 'Closed', '2025-10-09 14:25:00'),
('TOKEN-1020', 'Email', 20, '5551010020', '2025-10-10 09:20:00', 'Pending', NULL),
('TOKEN-1021', 'Web', 21, '5551010021', '2025-10-10 11:50:00', 'Open', NULL),
('TOKEN-1022', 'Phone', 22, '5551010022', '2025-10-11 15:30:00', 'Resolved', '2025-10-11 16:00:00'),
('TOKEN-1023', 'Phone', 23, '5551010023', '2025-10-11 17:00:00', 'Closed', '2025-10-11 17:15:00'),
('TOKEN-1024', 'Email', 24, '5551010024', '2025-10-12 10:10:00', 'Pending', NULL),
('TOKEN-1025', 'App', 25, '5551010025', '2025-10-12 13:40:00', 'Open', NULL),
('TOKEN-1026', 'Phone', 26, '5551010026', '2025-10-13 09:05:00', 'Closed', '2025-10-13 09:20:00'),
('TOKEN-1027', 'Web', 27, '5551010027', '2025-10-13 14:55:00', 'Resolved', '2025-10-13 15:30:00'),
('TOKEN-1028', 'Phone', 28, '5551010028', '2025-10-14 11:25:00', 'Open', NULL),
('TOKEN-1029', 'Email', 29, '5551010029', '2025-10-14 16:15:00', 'Pending', NULL),
('TOKEN-1030', 'Phone', 30, '5551010030', '2025-10-15 10:00:00', 'Closed', '2025-10-15 10:15:00');
GO




-- =============================================
-- STEP 3: Populate Device Table
-- =============================================
-- Linking to CustomerIDs 1-30
-- SerialNumbers are unique (SN-1001 to SN-1030)
INSERT INTO Device (CustomerID, Brand, Model, SerialNumber, DeviceType, PurchaseDate, WarrantyPeriodMonths) VALUES
(1, 'Apple', 'iPhone 13', 'SN-1001', 'Smartphone', '2024-05-10', 24), -- In Warranty
(2, 'Samsung', 'Galaxy S21', 'SN-1002', 'Smartphone', '2022-01-15', 24), -- Out of Warranty
(3, 'Dell', 'XPS 15', 'SN-1003', 'Laptop', '2023-11-20', 24), -- In Warranty
(4, 'HP', 'Pavilion 15', 'SN-1004', 'Laptop', '2021-06-10', 24), -- Out of Warranty
(5, 'Apple', 'MacBook Air', 'SN-1005', 'Laptop', '2024-08-01', 12), -- In Warranty
(6, 'Lenovo', 'ThinkPad X1', 'SN-1006', 'Laptop', '2023-02-14', 36), -- In Warranty
(7, 'Asus', 'ROG Strix', 'SN-1007', 'Laptop', '2025-01-05', 24), -- In Warranty (Brand new)
(8, 'Samsung', 'Galaxy Tab S7', 'SN-1008', 'Tablet', '2022-08-20', 24), -- Out of Warranty
(9, 'Apple', 'iPad Pro', 'SN-1009', 'Tablet', '2024-03-10', 12), -- In Warranty
(10, 'Xiaomi', 'Redmi Note 10', 'SN-1010', 'Smartphone', '2023-07-22', 24), -- In Warranty
(11, 'Huawei', 'MateBook D15', 'SN-1011', 'Laptop', '2022-11-11', 24), -- Out of Warranty
(12, 'Sony', 'PlayStation 5', 'SN-1012', 'Console', '2023-09-09', 12), -- Out of Warranty
(13, 'Microsoft', 'Surface Pro 7', 'SN-1013', 'Tablet', '2021-05-30', 24), -- Out of Warranty
(14, 'Apple', 'iPhone 11', 'SN-1014', 'Smartphone', '2020-09-15', 24), -- Out of Warranty
(15, 'Samsung', 'Galaxy A52', 'SN-1015', 'Smartphone', '2024-01-20', 24), -- In Warranty
(16, 'Acer', 'Nitro 5', 'SN-1016', 'Laptop', '2023-06-18', 24), -- Out of Warranty
(17, 'MSI', 'Katana GF66', 'SN-1017', 'Laptop', '2024-09-05', 24), -- In Warranty
(18, 'Oppo', 'Reno 5', 'SN-1018', 'Smartphone', '2022-03-12', 24), -- Out of Warranty
(19, 'Apple', 'Watch Series 7', 'SN-1019', 'Wearable', '2023-12-25', 12), -- Out of Warranty
(20, 'Samsung', 'Galaxy Watch 4', 'SN-1020', 'Wearable', '2024-06-15', 24), -- In Warranty
(21, 'LG', 'UltraGear Monitor', 'SN-1021', 'Monitor', '2023-04-10', 36), -- In Warranty
(22, 'Canon', 'EOS R50', 'SN-1022', 'Camera', '2024-02-28', 24), -- In Warranty
(23, 'Nikon', 'D3500', 'SN-1023', 'Camera', '2021-08-14', 24), -- Out of Warranty
(24, 'Dyson', 'V15 Detect', 'SN-1024', 'Appliance', '2024-10-01', 24), -- In Warranty
(25, 'Philips', 'Airfryer XXL', 'SN-1025', 'Appliance', '2023-01-10', 24), -- Out of Warranty
(26, 'Apple', 'AirPods Pro', 'SN-1026', 'Audio', '2024-07-07', 12), -- In Warranty
(27, 'JBL', 'Flip 6', 'SN-1027', 'Audio', '2022-05-20', 24), -- Out of Warranty
(28, 'Sony', 'WH-1000XM4', 'SN-1028', 'Audio', '2023-10-30', 24), -- In Warranty
(29, 'Logitech', 'MX Master 3', 'SN-1029', 'Accessory', '2023-03-15', 24), -- Out of Warranty
(30, 'Razer', 'BlackWidow V3', 'SN-1030', 'Accessory', '2024-11-20', 24); -- In Warranty
GO




-- =============================================
-- STEP 4: Populate Technician Table (Prerequisite)
-- =============================================
INSERT INTO Technician (Name, Phone, Expertise, AvailabilityStatus) VALUES
('Ali Yilmaz', '5552020001', 'Smartphone Repair', 'Available'),
('Veli Demir', '5552020002', 'Laptop Hardware', 'Busy'),
('Caner Erkin', '5552020003', 'Software Troubleshooting', 'Available'),
('Mert Gunok', '5552020004', 'Tablet Repair', 'Available'),
('Ozan Tufan', '5552020005', 'Motherboard Specialist', 'Busy'),
('Arda Guler', '5552020006', 'General Technician', 'Available'),
('Ferdi Kadioglu', '5552020007', 'Screen Replacement', 'Available'),
('Altay Bayindir', '5552020008', 'Battery Replacement', 'Busy'),
('Irfan Kahveci', '5552020009', 'Data Recovery', 'Available'),
('Cengiz Under', '5552020010', 'Networking', 'Available'),
('Hakan Calhanoglu', '5552020011', 'Smartphone Repair', 'Busy'),
('Merih Demiral', '5552020012', 'Laptop Hardware', 'Available'),
('Caglar Soyuncu', '5552020013', 'Console Repair', 'Available'),
('Zeki Celik', '5552020014', 'Printer Repair', 'Busy'),
('Orkun Kokcu', '5552020015', 'General Technician', 'Available'),
('Kerem Akturkoglu', '5552020016', 'Software Troubleshooting', 'Available'),
('Baris Alper', '5552020017', 'Screen Replacement', 'Busy'),
('Ismail Yuksek', '5552020018', 'Tablet Repair', 'Available'),
('Salih Ozcan', '5552020019', 'Motherboard Specialist', 'Available'),
('Kenan Yildiz', '5552020020', 'Data Recovery', 'Busy'),
('Semih Kilicsoy', '5552020021', 'Smartphone Repair', 'Available'),
('Yusuf Yazici', '5552020022', 'Laptop Hardware', 'Available'),
('Abdulkadir Omur', '5552020023', 'Console Repair', 'Busy'),
('Dorukhan Tokoz', '5552020024', 'General Technician', 'Available'),
('Ugurcan Cakir', '5552020025', 'Battery Replacement', 'Available'),
('Ridvan Yilmaz', '5552020026', 'Screen Replacement', 'Busy'),
('Yunus Akgun', '5552020027', 'Networking', 'Available'),
('Bertug Yildirim', '5552020028', 'Printer Repair', 'Available'),
('Enes Unal', '5552020029', 'Data Recovery', 'Busy'),
('Umut Nayir', '5552020030', 'General Technician', 'Available');
GO

-- =============================================
-- STEP 5: Populate SparePart Table (Prerequisite)
-- =============================================
INSERT INTO SparePart (PartName, PartCode, UnitCost, UnitPrice, StockQuantity, MinStockLevel, Supplier, Category) VALUES
('iPhone 13 Screen', 'SCR-IP13', 1500.00, 2500.00, 50, 5, 'Apple Parts Co.', 'Screen'),
('Samsung S21 Battery', 'BAT-S21', 300.00, 600.00, 100, 10, 'Samsung OEM', 'Battery'),
('DDR4 8GB RAM', 'RAM-DDR4-8', 400.00, 700.00, 80, 10, 'Kingston', 'Memory'),
('SSD 512GB NVMe', 'SSD-512', 600.00, 1000.00, 40, 5, 'Samsung OEM', 'Storage'),
('Dell XPS Charger', 'CHG-DELL', 250.00, 500.00, 30, 5, 'Dell Parts', 'Charger'),
('Thermal Paste', 'THM-PST', 50.00, 150.00, 200, 20, 'Arctic', 'Consumable'),
('HDMI Cable', 'CBL-HDMI', 30.00, 100.00, 150, 10, 'Generic', 'Cable'),
('iPhone Lightning Cable', 'CBL-LGT', 40.00, 120.00, 120, 15, 'Apple Parts Co.', 'Cable'),
('USB-C Hub', 'HUB-USBC', 200.00, 400.00, 45, 5, 'Anker', 'Accessory'),
('Screen Protector Glass', 'SCR-PROT', 10.00, 50.00, 300, 50, 'Generic', 'Accessory'),
('Laptop Keyboard (HP)', 'KBD-HP', 200.00, 450.00, 25, 3, 'HP Parts', 'Keyboard'),
('Mouse Battery (AA)', 'BAT-AA', 5.00, 20.00, 500, 50, 'Duracell', 'Battery'),
('Cleaning Cloth', 'CLN-CLTH', 2.00, 15.00, 1000, 100, 'Generic', 'Consumable'),
('iPad Pro Digitizer', 'DIG-IPAD', 1200.00, 2000.00, 20, 2, 'Apple Parts Co.', 'Screen'),
('PS5 Controller Stick', 'PS5-STK', 50.00, 150.00, 60, 10, 'Sony Parts', 'Controller'),
('MacBook Air Fan', 'FAN-MBA', 150.00, 350.00, 30, 5, 'Apple Parts Co.', 'Cooling'),
('Thermal Pad', 'THM-PAD', 20.00, 60.00, 100, 10, 'Grizzly', 'Cooling'),
('SATA Cable', 'CBL-SATA', 15.00, 50.00, 80, 10, 'Generic', 'Cable'),
('Power Supply Unit 500W', 'PSU-500', 400.00, 800.00, 15, 2, 'Corsair', 'Power'),
('CMOS Battery', 'BAT-CR2032', 5.00, 25.00, 200, 20, 'Panasonic', 'Battery'),
('Webcam Module', 'CAM-MOD', 100.00, 250.00, 25, 5, 'Logitech', 'Camera'),
('Speaker Set (Laptop)', 'SPK-LAP', 120.00, 300.00, 30, 5, 'Generic', 'Audio'),
('Wi-Fi Card', 'NET-WIFI', 150.00, 350.00, 40, 5, 'Intel', 'Networking'),
('Back Cover (iPhone)', 'CVR-IP13', 200.00, 500.00, 40, 5, 'Apple Parts Co.', 'Case'),
('Screw Set', 'SCR-SET', 10.00, 50.00, 100, 10, 'Generic', 'Consumable'),
('Liquid Damage Cleaner', 'LQD-CLN', 80.00, 200.00, 20, 5, 'Chemicals Inc', 'Consumable'),
('Soldering Wire', 'SLD-WIRE', 40.00, 100.00, 50, 5, 'Generic', 'Tool'),
('Antistatic Strap', 'ESD-STP', 20.00, 60.00, 30, 5, 'Generic', 'Tool'),
('Microphone Module', 'MIC-MOD', 80.00, 200.00, 35, 5, 'Generic', 'Audio'),
('SIM Tray', 'SIM-TRY', 10.00, 40.00, 100, 10, 'Generic', 'Accessory');
GO

-- =============================================
-- STEP 6: Populate ServiceRequest Table (Prerequisite)
-- =============================================
INSERT INTO ServiceRequest (CustomerID, DeviceID, TechnicianID, Status, Description, RequestDate) VALUES
(1, 1, 1, 'Assigned', 'Screen cracked', '2025-10-16 09:00:00'),
(2, 2, 8, 'Pending', 'Battery draining fast', '2025-10-16 09:30:00'),
(3, 3, 2, 'Assigned', 'Overheating issue', '2025-10-16 10:00:00'),
(4, 4, 11, 'Completed', 'Keyboard keys stuck', '2025-10-16 10:30:00'),
(5, 5, 1, 'Assigned', 'Trackpad not working', '2025-10-16 11:00:00'),
(6, 6, 2, 'Pending', 'Blue screen error', '2025-10-16 11:30:00'),
(7, 7, 5, 'Assigned', 'Fan noise loud', '2025-10-16 12:00:00'),
(8, 8, 4, 'Completed', 'Charging port loose', '2025-10-16 13:00:00'),
(9, 9, 7, 'Assigned', 'Screen ghost touch', '2025-10-16 13:30:00'),
(10, 10, 1, 'Pending', 'Camera lens broken', '2025-10-16 14:00:00'),
(11, 11, 2, 'Assigned', 'Hard drive failure', '2025-10-16 14:30:00'),
(12, 12, 13, 'Completed', 'Controller drift', '2025-10-16 15:00:00'),
(13, 13, 4, 'Assigned', 'Kickstand broken', '2025-10-16 15:30:00'),
(14, 14, 1, 'Pending', 'FaceID not working', '2025-10-16 16:00:00'),
(15, 15, 21, 'Assigned', 'Water damage check', '2025-10-16 16:30:00'),
(16, 16, 2, 'Completed', 'Hinge broken', '2025-10-17 09:00:00'),
(17, 17, 12, 'Assigned', 'RAM upgrade request', '2025-10-17 09:30:00'),
(18, 18, 1, 'Pending', 'Microphone muffled', '2025-10-17 10:00:00'),
(19, 19, 1, 'Assigned', 'Glass back cracked', '2025-10-17 10:30:00'),
(20, 20, 1, 'Completed', 'Strap replacement', '2025-10-17 11:00:00'),
(21, 21, 5, 'Assigned', 'Dead pixels', '2025-10-17 11:30:00'),
(22, 22, 29, 'Pending', 'SD card slot error', '2025-10-17 12:00:00'),
(23, 23, 29, 'Assigned', 'Lens cleaning', '2025-10-17 12:30:00'),
(24, 24, 14, 'Completed', 'Filter cleaning', '2025-10-17 13:00:00'),
(25, 25, 14, 'Assigned', 'Timer knob broken', '2025-10-17 13:30:00'),
(26, 26, 22, 'Pending', 'Left earbud quiet', '2025-10-17 14:00:00'),
(27, 27, 22, 'Assigned', 'Not pairing', '2025-10-17 14:30:00'),
(28, 28, 22, 'Completed', 'Battery replacement', '2025-10-17 15:00:00'),
(29, 29, 14, 'Assigned', 'Scroll wheel issue', '2025-10-17 15:30:00'),
(30, 30, 14, 'Pending', 'Keycap missing', '2025-10-17 16:00:00');
GO

USE TechnicalServiceDB;
GO

-- =============================================
-- 1. DROP EXISTING TABLES (Safe Order)
-- =============================================
-- We must drop 'PartsUsed' first because it references 'Repair'
IF OBJECT_ID('dbo.PartsUsed', 'U') IS NOT NULL 
    DROP TABLE dbo.PartsUsed;
GO

-- Now we can safely drop 'Repair'
IF OBJECT_ID('dbo.Repair', 'U') IS NOT NULL 
    DROP TABLE dbo.Repair;
GO

-- =============================================
-- 2. RE-CREATE REPAIR TABLE (Corrected)
-- =============================================
CREATE TABLE Repair (
    RepairID INT PRIMARY KEY IDENTITY(1,1),
    RequestID INT NOT NULL UNIQUE, 
    TechnicianID INT NOT NULL,
    StartDate DATETIME,
    EndDate DATETIME,
    RepairDetails NVARCHAR(MAX),
    LaborCost DECIMAL(10, 2) DEFAULT 0,
    PartsCost DECIMAL(10, 2) DEFAULT 0,
    TotalCost AS (LaborCost + PartsCost),
    DiscountAmount DECIMAL(10, 2) DEFAULT 0,
    FinalPrice DECIMAL(10, 2),
    PaymentStatus NVARCHAR(20) CHECK (PaymentStatus IN ('Pending', 'Paid', 'Warranty', 'Cancelled')),
    PaymentMethod NVARCHAR(50),
    InvoiceNumber NVARCHAR(50), -- Removed 'UNIQUE' keyword here to allow multiple NULLs
    FOREIGN KEY (RequestID) REFERENCES ServiceRequest(RequestID),
    FOREIGN KEY (TechnicianID) REFERENCES Technician(TechnicianID),
    CONSTRAINT CHK_Dates CHECK (EndDate >= StartDate)
);
GO

-- Create the Filtered Index to handle "Unique only if not NULL"
CREATE UNIQUE NONCLUSTERED INDEX IX_Unique_Invoice_NotNull
ON Repair(InvoiceNumber)
WHERE InvoiceNumber IS NOT NULL;
GO

-- =============================================
-- 3. RE-CREATE PARTSUSED TABLE
-- =============================================
CREATE TABLE PartsUsed (
    PartsUsedID INT PRIMARY KEY IDENTITY(1,1),
    RepairID INT NOT NULL,
    PartID INT NOT NULL,
    Quantity INT NOT NULL CHECK (Quantity > 0),
    UnitPrice DECIMAL(10, 2) NOT NULL,
    TotalPrice DECIMAL(10, 2),
    IsWarrantyCovered BIT DEFAULT 0,
    FOREIGN KEY (RepairID) REFERENCES Repair(RepairID),
    FOREIGN KEY (PartID) REFERENCES SparePart(PartID)
);
GO

-- =============================================
-- 4. POPULATE REPAIR DATA (30 Rows)
-- =============================================
INSERT INTO Repair (RequestID, TechnicianID, StartDate, EndDate, PaymentStatus, InvoiceNumber) VALUES
(1, 1, '2025-10-16 09:15:00', NULL, 'Pending', NULL),
(3, 2, '2025-10-16 10:15:00', NULL, 'Pending', NULL),
(4, 11, '2025-10-16 10:45:00', '2025-10-16 12:00:00', 'Paid', 'INV-1004'),
(5, 1, '2025-10-16 11:15:00', NULL, 'Pending', NULL),
(7, 5, '2025-10-16 12:15:00', NULL, 'Pending', NULL),
(8, 4, '2025-10-16 13:15:00', '2025-10-16 14:00:00', 'Paid', 'INV-1008'),
(9, 7, '2025-10-16 13:45:00', NULL, 'Pending', NULL),
(11, 2, '2025-10-16 14:45:00', NULL, 'Pending', NULL),
(12, 13, '2025-10-16 15:15:00', '2025-10-16 16:00:00', 'Paid', 'INV-1012'),
(13, 4, '2025-10-16 15:45:00', NULL, 'Pending', NULL),
(15, 21, '2025-10-16 16:45:00', NULL, 'Pending', NULL),
(16, 2, '2025-10-17 09:15:00', '2025-10-17 11:00:00', 'Paid', 'INV-1016'),
(17, 12, '2025-10-17 09:45:00', NULL, 'Pending', NULL),
(19, 1, '2025-10-17 10:45:00', NULL, 'Pending', NULL),
(20, 1, '2025-10-17 11:15:00', '2025-10-17 11:45:00', 'Paid', 'INV-1020'),
(21, 5, '2025-10-17 11:45:00', NULL, 'Pending', NULL),
(23, 29, '2025-10-17 12:45:00', NULL, 'Pending', NULL),
(24, 14, '2025-10-17 13:15:00', '2025-10-17 13:45:00', 'Paid', 'INV-1024'),
(25, 14, '2025-10-17 13:45:00', NULL, 'Pending', NULL),
(27, 22, '2025-10-17 14:45:00', NULL, 'Pending', NULL),
(28, 22, '2025-10-17 15:15:00', '2025-10-17 16:00:00', 'Paid', 'INV-1028'),
(29, 14, '2025-10-17 15:45:00', NULL, 'Pending', NULL),
(2, 8, '2025-10-18 09:00:00', NULL, 'Pending', NULL),
(6, 2, '2025-10-18 09:30:00', NULL, 'Pending', NULL),
(10, 1, '2025-10-18 10:00:00', NULL, 'Pending', NULL),
(14, 1, '2025-10-18 10:30:00', NULL, 'Pending', NULL),
(18, 1, '2025-10-18 11:00:00', NULL, 'Pending', NULL),
(22, 29, '2025-10-18 11:30:00', NULL, 'Pending', NULL),
(26, 22, '2025-10-18 12:00:00', NULL, 'Pending', NULL),
(30, 14, '2025-10-18 12:30:00', NULL, 'Pending', NULL);
GO

-- =============================================
-- 5. POPULATE PARTSUSED DATA (30 Rows)
-- =============================================
INSERT INTO PartsUsed (RepairID, PartID, Quantity, UnitPrice, TotalPrice, IsWarrantyCovered) VALUES
(1, 1, 1, 2500.00, 2500.00, 0),
(2, 2, 1, 600.00, 600.00, 0),
(3, 6, 1, 150.00, 150.00, 1),
(3, 16, 1, 350.00, 350.00, 1),
(4, 11, 1, 450.00, 450.00, 0),
(5, 5, 1, 500.00, 500.00, 0),
(6, 4, 1, 1000.00, 1000.00, 0),
(7, 16, 1, 350.00, 350.00, 1),
(8, 7, 1, 100.00, 100.00, 0),
(9, 14, 1, 2000.00, 2000.00, 0),
(10, 21, 1, 250.00, 250.00, 1),
(11, 4, 1, 1000.00, 1000.00, 0),
(12, 15, 2, 150.00, 300.00, 0),
(13, 25, 1, 50.00, 50.00, 0),
(14, 24, 1, 500.00, 500.00, 0),
(15, 26, 1, 200.00, 200.00, 0),
(16, 25, 1, 50.00, 50.00, 0),
(17, 3, 2, 700.00, 1400.00, 0),
(18, 29, 1, 200.00, 200.00, 0),
(19, 24, 1, 500.00, 500.00, 0),
(20, 10, 1, 50.00, 50.00, 0),
(21, 1, 1, 2500.00, 2500.00, 0),
(22, 12, 2, 20.00, 40.00, 0),
(23, 13, 1, 15.00, 15.00, 0),
(24, 13, 1, 15.00, 15.00, 1),
(25, 25, 1, 50.00, 50.00, 0),
(26, 13, 1, 15.00, 15.00, 0),
(27, 12, 2, 20.00, 40.00, 0),
(28, 12, 2, 20.00, 40.00, 0),
(29, 25, 1, 50.00, 50.00, 0),
(30, 25, 1, 50.00, 50.00, 0);
GO

UPDATE sr
SET 
    -- 1. Calculate when the warranty expires (Purchase Date + Warranty Months)
    sr.WarrantyEndDate = DATEADD(MONTH, d.WarrantyPeriodMonths, d.PurchaseDate),
    
    -- 2. Determine if it was under warranty AT THE TIME of the request
    sr.IsUnderWarranty = CASE 
                            WHEN DATEADD(MONTH, d.WarrantyPeriodMonths, d.PurchaseDate) >= sr.RequestDate 
                            THEN 1 
                            ELSE 0 
                         END
FROM ServiceRequest sr
INNER JOIN Device d ON sr.DeviceID = d.DeviceID;
GO

UPDATE Repair
SET 
    RepairDetails = 'Standard repair procedure applied. Replaced faulty components.',
    PaymentMethod = CASE 
                        WHEN PaymentStatus = 'Paid' THEN 'Credit Card' 
                        ELSE NULL 
                    END;
GO

-- 2. Update PartsCost by summing up the PartsUsed table
UPDATE R
SET R.PartsCost = ISNULL((SELECT SUM(TotalPrice) 
                          FROM PartsUsed PU 
                          WHERE PU.RepairID = R.RepairID), 0)
FROM Repair R;
GO

-- 3. Update LaborCost (Assign 500.00 to any repair that used parts, else 100.00)
UPDATE Repair
SET LaborCost = CASE 
                    WHEN PartsCost > 0 THEN 500.00 
                    ELSE 100.00 
                END;
GO

-- 4. Calculate FinalPrice based on Warranty Logic
-- Rule: TotalCost = Labor + Parts. 
-- Rule: If UnderWarranty = 1, FinalPrice is 0. Otherwise, FinalPrice = TotalCost.
UPDATE R
SET R.FinalPrice = CASE 
                       WHEN SR.IsUnderWarranty = 1 THEN 0.00 
                       ELSE (R.LaborCost + R.PartsCost) - R.DiscountAmount 
                   END
FROM Repair R
INNER JOIN ServiceRequest SR ON R.RequestID = SR.RequestID;

-- =============================================
-- 1. FIX REPAIR DETAILS
-- =============================================
-- Set a standard professional message for all repairs
UPDATE Repair
SET RepairDetails = 'Diagnostics performed. Faulty component identified and replaced. System stability test passed.';
GO

-- Make it look more real by varying a few (Optional, but looks better)
UPDATE Repair 
SET RepairDetails = 'Deep cleaning performed. Thermal paste reapplied. Fan replaced.' 
WHERE RepairID % 3 = 0; -- Updates every 3rd row

UPDATE Repair 
SET RepairDetails = 'Software firmware updated. Storage device replaced and OS re-installed.' 
WHERE RepairID % 4 = 0; -- Updates every 4th row
GO

-- =============================================
-- 2. FIX PAYMENT METHOD
-- =============================================
-- logic: If Status is 'Paid', they must have a payment method.
-- logic: If Status is 'Pending' or 'Warranty', PaymentMethod stays NULL.

-- Set 'Credit Card' for most paid items
UPDATE Repair
SET PaymentMethod = 'Credit Card'
WHERE PaymentStatus = 'Paid';
GO

-- Vary it slightly (Some paid by Cash)
UPDATE Repair
SET PaymentMethod = 'Cash'
WHERE PaymentStatus = 'Paid' AND RepairID % 2 = 0;
GO

-- =============================================
-- 1. RE-VERIFY WARRANTY STATUS (Safety Step)
-- =============================================
-- Ensures every request has the correct IsUnderWarranty flag based on dates
UPDATE sr
SET 
    sr.WarrantyEndDate = DATEADD(MONTH, d.WarrantyPeriodMonths, d.PurchaseDate),
    sr.IsUnderWarranty = CASE 
                            WHEN DATEADD(MONTH, d.WarrantyPeriodMonths, d.PurchaseDate) >= sr.RequestDate 
                            THEN 1 
                            ELSE 0 
                         END
FROM ServiceRequest sr
INNER JOIN Device d ON sr.DeviceID = d.DeviceID;
GO

-- =============================================
-- 2. FIX DISCOUNT AMOUNT
-- =============================================
-- Logic: If it is under warranty, the Discount should equal the Total Cost (100% off).
-- If not under warranty, Discount remains 0 (or whatever manual discount you applied).
UPDATE R
SET R.DiscountAmount = CASE 
                           WHEN SR.IsUnderWarranty = 1 THEN (R.LaborCost + R.PartsCost)
                           ELSE 0.00 
                       END
FROM Repair R
INNER JOIN ServiceRequest SR ON R.RequestID = SR.RequestID;
GO

-- =============================================
-- 3. RE-CALCULATE FINAL PRICE
-- =============================================
-- Logic: TotalCost - DiscountAmount = FinalPrice
UPDATE Repair
SET FinalPrice = (LaborCost + PartsCost) - DiscountAmount;
GO

SELECT * FROM vw_FinancialReport;

SELECT * FROM vw_LowStockAlerts;

SELECT * FROM vw_TechnicianWorkload;

SELECT * FROM vw_WarrantyDevices;