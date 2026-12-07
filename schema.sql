CREATE DATABASE CinemaDB_1258006;
GO
USE CinemaDB_1258006;
GO

CREATE TABLE Movie
	(mID		INT		NOT NULL,
	 mName		NVARCHAR(50)		NOT NULL,
	 duration	INT				NOT NULL,
	 genre		NVARCHAR(30)		NOT NULL,
	 PRIMARY KEY(mID),
	 CONSTRAINT Duration_Check CHECK (duration > 0));

CREATE TABLE Theater
	(tID		CHAR(6)		NOT NULL,
	 tName		NVARCHAR(50),
	 PRIMARY KEY(tID));

CREATE TABLE Customer
	(cID		CHAR(6)		NOT NULL,
	 cName		NVARCHAR(20),
	 isMember	CHAR(1),
	 PRIMARY KEY(cID),
	 CONSTRAINT isMember_Check CHECK(isMember IN ('Y','N')));

CREATE TABLE PurchaseMethod
	(cID		CHAR(6)		NOT NULL,
	 method		NVARCHAR(20),
	 PRIMARY KEY(cID,method),
	 FOREIGN KEY(cID) REFERENCES Customer(cID));

CREATE TABLE Showtime
	(sID		CHAR(6)		NOT NULL,
	 mID		INT		NOT NULL,
	 tID		CHAR(6)		NOT NULL,
	 dateTime	DATETIME,
	 format		VARCHAR(5),
	 PRIMARY KEY(sID),
	 FOREIGN KEY(mID)  REFERENCES Movie(mID),
	 FOREIGN KEY(tID)  REFERENCES Theater(tID),
	 CONSTRAINT Format_Check CHECK (format IN ('2D','3D')));

CREATE TABLE Ticket
	(ticketID		CHAR(8)		NOT NULL,
	 cID			CHAR(6)		NOT NULL,
	 sID			CHAR(6)		NOT NULL,
	 ticketType		NVARCHAR(10),
	 seatNo			VARCHAR(10),
	 purchaseDate	DATE,
	 PRIMARY KEY(ticketID),
	 FOREIGN KEY(cID) REFERENCES Customer(cID),
	 FOREIGN KEY(sID) REFERENCES Showtime(sID),
	 CONSTRAINT TicketType_CHECK CHECK (ticketType IN (N'一般',N'優惠')),
	 CONSTRAINT Seat_Unique UNIQUE (sID,seatNo));



---- 1. Movie 電影資料
INSERT INTO Movie VALUES
(1, N'星際效應', 169, N'劇情'),
(2, N'你的名字', 112, N'愛情'),
(3, N'沙丘', 150, N'科幻'),
(4, N'黑豹', 131, N'動作'),
(5, N'人生大事', 132, N'劇情'),
(6, N'捍衛任務4', 145, N'動作'),
(7, N'腦筋急轉彎', 108, N'動畫'),
(8, N'侏羅紀世界', 110, N'冒險'),
(9, N'灌籃高手 THE FIRST', 120, N'動畫'),
(10, N'寄生上流', 130, N'犯罪'),
(11, N'樂來越愛你', 128, N'歌舞'),
(12, N'1917', 119, N'戰爭');
GO
INSERT INTO Movie VALUES
(13, N'阿凡達：水之道', 192, N'科幻'),
(14, N'奧本海默', 161, N'劇情'),
(15, N'超級瑪利歐兄弟電影版', 92, N'動畫'),
(16, N'蜘蛛人：穿越新宇宙', 140, N'動畫'),
(17, N'神鬼奇航', 115, N'冒險'),
(18, N'魔法公主', 118, N'動畫'),
(19, N'天氣之子', 125, N'動畫'),
(20, N'玩具總動員4', 100, N'動畫'),
(21, N'鋼鐵人3', 130, N'動作'),
(22, N'復仇者聯盟：終局之戰', 181, N'動作'),
(23, N'冰雪奇緣2', 103, N'動畫'),
(24, N'侏羅紀公園', 110, N'冒險'),
(25, N'小丑', 122, N'劇情'),
(26, N'捍衛戰士：獨行俠', 132, N'動作'),
(27, N'厲陰宅', 125, N'驚悚'),
(28, N'魔髮奇緣', 99, N'動畫'),
(29, N'少年Pi的奇幻漂流', 122, N'冒險'),
(30, N'可可夜總會', 105, N'動畫'),
(31, N'葉問', 113, N'動作'),
(32, N'悍將', 157, N'動作');
GO

---- 2. Theater 影廳資料
INSERT INTO Theater VALUES
('T001', N'台中一館 IMAX廳'),
('T002', N'台中二館 數位廳'),
('T003', N'台中三館 杜比廳'),
('T004', N'台中四館 豪華廳'),
('T005', N'台中五館 4DX廳');
GO

---- 3. Customer 顧客資料
INSERT INTO Customer VALUES
('C001', N'陳怡君', 'Y'),
('C002', N'林志明', 'Y'),
('C003', N'黃雅婷', 'N'),
('C004', N'張家豪', 'Y'),
('C005', N'李淑芬', 'N'),
('C006', N'王建宏', 'Y'),
('C007', N'吳佩珊', 'N'),
('C008', N'劉冠宇', 'Y'),
('C009', N'蔡欣怡', 'N'),
('C010', N'楊俊傑', 'Y'),
('C011', N'許宜蓁', 'Y'),
('C012', N'鄭承恩', 'N'),
('C013', N'謝詩涵', 'Y'),
('C014', N'郭柏翰', 'N'),
('C015', N'洪品妤', 'Y'),
('C016', N'曾宗翰', 'Y'),
('C017', N'邱郁婷', 'N'),
('C018', N'廖彥廷', 'Y'),
('C019', N'賴思妤', 'Y'),
('C020', N'周子軒', 'N'),
('C021', N'徐雅雯', 'Y'),
('C022', N'蘇宇翔', 'N'),
('C023', N'葉婉婷', 'Y'),
('C024', N'莊冠廷', 'Y'),
('C025', N'呂佳穎', 'N'),
('C026', N'江哲瑋', 'Y'),
('C027', N'何筱涵', 'Y'),
('C028', N'蕭育誠', 'N'),
('C029', N'羅映彤', 'Y'),
('C030', N'高信宏', 'Y'),
('C031', N'潘芷晴', 'N'),
('C032', N'簡昱廷', 'Y'),
('C033', N'朱心怡', 'Y'),
('C034', N'鍾偉倫', 'N'),
('C035', N'彭怡萱', 'Y');
GO


---- 4. PurchaseMethod 購票方式
INSERT INTO PurchaseMethod VALUES
('C001', N'現金'),
('C001', N'網路'),
('C002', N'APP'),
('C003', N'現金'),
('C004', N'網路'),
('C005', N'APP'),
('C006', N'自助機台'),
('C007', N'現金'),
('C008', N'網路'),
('C009', N'自助機台'),
('C010', N'APP'),
('C011', N'現金'),
('C012', N'網路'),
('C013', N'自助機台'),
('C014', N'現金'),
('C015', N'APP'),
('C016', N'網路'),
('C017', N'自助機台'),
('C018', N'現金'),
('C019', N'APP'),
('C020', N'網路'),
('C021', N'自助機台'),
('C022', N'APP'),
('C023', N'現金'),
('C024', N'網路'),
('C025', N'自助機台'),
('C026', N'現金'),
('C027', N'網路'),
('C028', N'APP'),
('C029', N'自助機台'),
('C030', N'現金'),
('C031', N'APP'),
('C032', N'網路'),
('C033', N'APP'),
('C034', N'自助機台'),
('C035', N'現金');
GO

---- 5. Showtime 場次資料
INSERT INTO Showtime VALUES
('S001',1,'T001','2025-10-20 13:30','2D'),
('S002',2,'T002','2025-10-20 15:30','3D'),
('S003',3,'T003','2025-10-21 17:00','2D'),
('S004',4,'T004','2025-10-21 19:30','3D'),
('S005',5,'T005','2025-10-21 21:30','2D'),
('S006',6,'T001','2025-10-22 10:00','2D'),
('S007',7,'T002','2025-10-22 13:00','3D'),
('S008',8,'T003','2025-10-22 15:30','2D'),
('S009',9,'T004','2025-10-22 18:00','2D'),
('S010',10,'T005','2025-10-22 20:30','3D'),
('S011',11,'T001','2025-10-23 11:00','2D'),
('S012',12,'T002','2025-10-23 13:30','2D'),
('S013',1,'T003','2025-10-23 16:00','3D'),
('S014',2,'T004','2025-10-23 18:30','2D'),
('S015',3,'T005','2025-10-24 10:00','2D'),
('S016',4,'T001','2025-10-24 12:00','3D'),
('S017',5,'T002','2025-10-24 14:30','2D'),
('S018',6,'T003','2025-10-24 17:00','3D'),
('S019',7,'T004','2025-10-24 19:30','2D'),
('S020',8,'T005','2025-10-24 21:30','3D'),
('S021',9,'T001','2025-10-25 10:00','2D'),
('S022',10,'T002','2025-10-25 13:00','2D'),
('S023',11,'T003','2025-10-25 15:30','3D'),
('S024',12,'T004','2025-10-25 18:00','2D'),
('S025',1,'T005','2025-10-25 20:30','2D'),
('S026',2,'T001','2025-10-26 11:00','3D'),
('S027',3,'T002','2025-10-26 13:30','2D'),
('S028',4,'T003','2025-10-26 16:00','3D'),
('S029',5,'T004','2025-10-26 18:30','2D'),
('S030',6,'T005','2025-10-26 21:00','3D'),
('S031',7,'T001','2025-10-27 10:30','2D'),
('S032',8,'T002','2025-10-27 13:00','3D'),
('S033',9,'T003','2025-10-27 15:30','2D'),
('S034',10,'T004','2025-10-27 18:00','3D'),
('S035',11,'T005','2025-10-27 20:30','2D'),
('S036',12,'T001','2025-10-28 11:00','3D'),
('S037',1,'T002','2025-10-28 13:30','2D'),
('S038',2,'T003','2025-10-28 16:00','3D'),
('S039',3,'T004','2025-10-28 18:30','2D'),
('S040',4,'T005','2025-10-28 21:00','3D');
GO

---- 檢查筆數
SELECT COUNT(*) AS MovieCount FROM Movie;
SELECT COUNT(*) AS CustomerCount FROM Customer;
SELECT COUNT(*) AS ShowtimeCount FROM Showtime;

---- 6. Ticket 票券資料
INSERT INTO Ticket VALUES
('T0000001','C001','S001',N'一般','A1','2025-10-15'),
('T0000002','C002','S002',N'優惠','A2','2025-10-15'),
('T0000003','C003','S003',N'一般','B1','2025-10-15'),
('T0000004','C004','S004',N'優惠','B2','2025-10-16'),
('T0000005','C005','S005',N'一般','C1','2025-10-16'),
('T0000006','C006','S006',N'優惠','C2','2025-10-16'),
('T0000007','C007','S007',N'一般','D1','2025-10-17'),
('T0000008','C008','S008',N'優惠','D2','2025-10-17'),
('T0000009','C009','S009',N'一般','E1','2025-10-17'),
('T0000010','C010','S010',N'優惠','E2','2025-10-18'),
('T0000011','C011','S011',N'一般','F1','2025-10-18'),
('T0000012','C012','S012',N'優惠','F2','2025-10-18'),
('T0000013','C013','S013',N'一般','G1','2025-10-19'),
('T0000014','C014','S014',N'優惠','G2','2025-10-19'),
('T0000015','C015','S015',N'一般','H1','2025-10-19'),
('T0000016','C016','S016',N'優惠','H2','2025-10-20'),
('T0000017','C017','S017',N'一般','I1','2025-10-20'),
('T0000018','C018','S018',N'優惠','I2','2025-10-20'),
('T0000019','C019','S019',N'一般','J1','2025-10-21'),
('T0000020','C020','S020',N'優惠','J2','2025-10-21'),
('T0000021','C021','S021',N'一般','K1','2025-10-21'),
('T0000022','C022','S022',N'優惠','K2','2025-10-22'),
('T0000023','C023','S023',N'一般','L1','2025-10-22'),
('T0000024','C024','S024',N'優惠','L2','2025-10-22'),
('T0000025','C025','S025',N'一般','M1','2025-10-23'),
('T0000026','C026','S026',N'優惠','M2','2025-10-23'),
('T0000027','C027','S027',N'一般','N1','2025-10-23'),
('T0000028','C028','S028',N'優惠','N2','2025-10-24'),
('T0000029','C029','S029',N'一般','O1','2025-10-24'),
('T0000030','C030','S030',N'優惠','O2','2025-10-24'),
('T0000031','C031','S031',N'一般','P1','2025-10-25'),
('T0000032','C032','S032',N'優惠','P2','2025-10-25'),
('T0000033','C033','S033',N'一般','Q1','2025-10-25'),
('T0000034','C034','S034',N'優惠','Q2','2025-10-26'),
('T0000035','C035','S035',N'一般','R1','2025-10-26'),
('T0000036','C001','S036',N'優惠','R2','2025-10-26'),
('T0000037','C002','S037',N'一般','S1','2025-10-27'),
('T0000038','C003','S038',N'優惠','S2','2025-10-27'),
('T0000039','C004','S039',N'一般','T1','2025-10-27'),
('T0000040','C005','S040',N'優惠','T2','2025-10-27'),
('T0000041','C006','S001',N'一般','U1','2025-10-28'),
('T0000042','C007','S002',N'優惠','U2','2025-10-28'),
('T0000043','C008','S003',N'一般','V1','2025-10-28'),
('T0000044','C009','S004',N'優惠','V2','2025-10-28'),
('T0000045','C010','S005',N'一般','W1','2025-10-28'),
('T0000046','C011','S006',N'優惠','W2','2025-10-28'),
('T0000047','C012','S007',N'一般','X1','2025-10-28'),
('T0000048','C013','S008',N'優惠','X2','2025-10-28'),
('T0000049','C014','S009',N'一般','Y1','2025-10-29'),
('T0000050','C015','S010',N'優惠','Y2','2025-10-29'),
('T0000051','C016','S011',N'一般','Z1','2025-10-29'),
('T0000052','C017','S012',N'優惠','Z2','2025-10-29'),
('T0000053','C018','S013',N'一般','A3','2025-10-29'),
('T0000054','C019','S014',N'優惠','B3','2025-10-29'),
('T0000055','C020','S015',N'一般','C3','2025-10-29'),
('T0000056','C021','S016',N'優惠','D3','2025-10-29'),
('T0000057','C022','S017',N'一般','E3','2025-10-29'),
('T0000058','C023','S018',N'優惠','F3','2025-10-29'),
('T0000059','C024','S019',N'一般','G3','2025-10-29'),
('T0000060','C025','S020',N'優惠','H3','2025-10-29');
GO
---- Week 9：預存程序
/* 預存程序一：依片名查詢場次 */
CREATE PROCEDURE GetShowtimeMovie
    @movieName NVARCHAR(50)
AS
BEGIN
    SELECT 
        M.mName AS 電影名稱,
        S.sID AS 場次編號,
        T.tName AS 影廳名稱,
        S.dateTime AS 放映時間,
        S.format AS 放映格式
    FROM Showtime AS S
    JOIN Movie AS M ON S.mID = M.mID
    JOIN Theater AS T ON S.tID = T.tID
    WHERE M.mName = @movieName
    ORDER BY S.dateTime;
END;
GO

EXEC GetShowtimeMovie @movieName = N'星際效應';


/* 預存程序二：依會員身分統計購票數 */
CREATE PROCEDURE GetCustomerTicketCount
    @isMember CHAR(1)
AS
BEGIN
    SELECT 
        C.cID AS 顧客編號,
        C.cName AS 顧客姓名,
        C.isMember AS 是否會員,
        COUNT(T.ticketID) AS 購票次數
    FROM Customer AS C
    LEFT JOIN Ticket AS T ON C.cID = T.cID
    WHERE C.isMember = @isMember
    GROUP BY C.cID, C.cName, C.isMember
    ORDER BY COUNT(T.ticketID) DESC;
END;
GO
EXEC GetCustomerTicketCount @isMember = 'Y';


-------------------------week10
CREATE PROCEDURE usp_GetTheaterShowtimes
    @tID CHAR(6)
AS
BEGIN
    SELECT 
        S.sID AS 場次編號,
        M.mName AS 電影名稱,
        S.dateTime AS 放映時間,
        S.format AS 放映格式
    FROM Showtime S
    JOIN Movie M ON S.mID = M.mID
    WHERE S.tID = @tID
    ORDER BY S.dateTime;
END;
GO
EXEC usp_GetTheaterShowtimes 'T001';

------------------------------------week11
-------1.
CREATE TABLE TicketLog (
    logID INT IDENTITY(1,1) PRIMARY KEY,
    ticketID CHAR(8),
    cID CHAR(6),
    sID CHAR(6),
    purchaseDate DATE,
    logTime DATETIME
);
GO

CREATE TRIGGER trg_Ticket_Insert_Log
ON Ticket
AFTER INSERT
AS
BEGIN
    INSERT INTO TicketLog (ticketID, cID, sID, purchaseDate, logTime)
    SELECT ticketID, cID, sID, purchaseDate, GETDATE()
    FROM inserted;
END;
GO

INSERT INTO Ticket VALUES
('T9999999','C001','S001',N'一般','Z9','2025-11-01');

SELECT * FROM TicketLog;
------------2.
CREATE TRIGGER trg_NoDelete_Movie_WithShowtimes
ON Movie
INSTEAD OF DELETE
AS
BEGIN
    IF EXISTS (
        SELECT 1
        FROM Showtime S
        JOIN deleted D ON S.mID = D.mID
    )
    BEGIN
        RAISERROR(N'此電影仍有排定場次，禁止刪除。', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END

    DELETE FROM Movie
    WHERE mID IN (SELECT mID FROM deleted);
END;
GO
---- 額外新增：連動刪除的 TRIGGER
CREATE TRIGGER trg_Delete_Showtimes_WhenMovieDeleted
ON Movie
AFTER DELETE
AS
BEGIN
    DELETE FROM Showtime
    WHERE mID IN (SELECT mID FROM deleted);
END;
GO
CREATE TRIGGER trg_Delete_Tickets_WhenShowtimeDeleted
ON Showtime
AFTER DELETE
AS
BEGIN
    DELETE FROM Ticket
    WHERE sID IN (SELECT sID FROM deleted);
END;
GO

DELETE FROM Movie WHERE mID = 1;


--------week12
--1.
BEGIN TRY
    BEGIN TRAN   -- 交易開始

    INSERT INTO Ticket VALUES
    ('TX999998','C002','S001',N'一般','Z10','2025-12-10');

    -- 座位 A1 在 S001 已被占用 → 違反 UNIQUE → 觸發 ROLLBACK
    COMMIT TRAN   -- 成功才提交
    PRINT N'交易成功：票已建立';
END TRY
BEGIN CATCH
    ROLLBACK TRAN  -- 若出錯則回復資料
    PRINT N'交易失敗：座位已被占用，資料已還原';
END CATCH;
-- 2. 新增 sales 欄位（示範隔離等級）
ALTER TABLE Movie ADD sales INT;
GO

UPDATE Movie SET sales = 0 WHERE sales IS NULL;
SELECT mID,mName,sales FROM Movie WHERE mID = 2;
---- Session A（不提交 → 製造未提交資料）
BEGIN TRAN;
UPDATE Movie SET sales = sales + 10 WHERE mID = 2;
-- 暫停，不要 COMMIT、不要 ROLLBACK

---- Session B（設定 READ UNCOMMITTED → 允許 Dirty Read）
SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
SELECT mID, mName, sales FROM Movie WHERE mID = 2;

---- Session B（設定 READ COMMITTED → 不允許髒讀）
SET TRANSACTION ISOLATION LEVEL READ COMMITTED; -- SQL Server 預設
SELECT mID, mName, sales FROM Movie WHERE mID = 2;
COMMIT TRAN;

-----week13,14
-- =============================================
-- 0. 清除作業（避免舊物件殘留導致錯誤）
-- =============================================
DROP PROCEDURE IF EXISTS dbo.sp_Evaluate_Accuracy;
DROP PROCEDURE IF EXISTS dbo.sp_Predict_NewOrders;
DROP PROCEDURE IF EXISTS dbo.sp_Train_Model;
DROP VIEW IF EXISTS dbo.vw_Training_Data;
DROP TABLE IF EXISTS dbo.ValidationData;
DROP TABLE IF EXISTS dbo.PredictionResults;
DROP TABLE IF EXISTS dbo.NewOrders;
-- 不刪除模型表，只清空內容
IF OBJECT_ID('dbo.ML_SimpleModel', 'U') IS NOT NULL TRUNCATE TABLE dbo.ML_SimpleModel;
GO

-- =============================================
-- 1. 基礎建設（資料表）
-- =============================================

-- 1.1 模型儲存表
IF OBJECT_ID('dbo.ML_SimpleModel', 'U') IS NULL
CREATE TABLE dbo.ML_SimpleModel (
    ModelName NVARCHAR(50) PRIMARY KEY,
    ModelBinary VARBINARY(MAX) NOT NULL,
    CreatedDate DATETIME DEFAULT GETDATE()
);
GO

-- 1.2 新訂單資料表（應用情境用）
CREATE TABLE dbo.NewOrders (
    OrderID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerName NVARCHAR(50),
    TotalQty INT
);
GO

-- 1.3 預測結果表（應用情境用）
CREATE TABLE dbo.PredictionResults (
    OrderID INT,
    CustomerName NVARCHAR(50),
    PredictedLabel INT,
    Probability FLOAT,
    PredictionDate DATETIME DEFAULT GETDATE()
);
GO

-- 1.4 驗證用測試表（算正確率用）
CREATE TABLE dbo.ValidationData (
    CustomerName NVARCHAR(50),
    TotalQty INT,
    ActualLabel INT 
);
GO

-- 1.5 填入測試資料
INSERT INTO dbo.NewOrders (CustomerName, TotalQty) VALUES 
(N'新客戶A', 12), (N'新客戶B', 600), (N'新客戶C', 250);

INSERT INTO dbo.ValidationData VALUES 
(N'測試客戶A (小量)', 5, 0),
(N'測試客戶B (中量)', 150, 1),
(N'測試客戶C (大量)', 500, 1);
GO

-- =============================================
-- 2. 建立 View（必須在 GO 之後）
-- =============================================
CREATE VIEW dbo.vw_Training_Data AS
SELECT 1 AS ID, 0 AS Label, 5 AS TotalQty UNION ALL
SELECT 2 AS ID, 1 AS Label, 100 AS TotalQty UNION ALL
SELECT 3 AS ID, 0 AS Label, 3 AS TotalQty UNION ALL
SELECT 4 AS ID, 1 AS Label, 150 AS TotalQty UNION ALL
SELECT 5 AS ID, 0 AS Label, 10 AS TotalQty UNION ALL
SELECT 6 AS ID, 1 AS Label, 200 AS TotalQty UNION ALL
SELECT 7 AS ID, 0 AS Label, 2 AS TotalQty UNION ALL
SELECT 8 AS ID, 1 AS Label, 120 AS TotalQty UNION ALL
SELECT 9 AS ID, 0 AS Label, 8 AS TotalQty UNION ALL
SELECT 10 AS ID, 1 AS Label, 300 AS TotalQty;
GO

-- =============================================
-- 3. 模型訓練程序 (Training)
-- =============================================
CREATE PROCEDURE dbo.sp_Train_Model
AS
BEGIN
    SET NOCOUNT ON;
    DELETE FROM dbo.ML_SimpleModel WHERE ModelName = 'HighValue_Logistic';

    DECLARE @PythonScript NVARCHAR(MAX) = N'
import pandas as pd
import pickle
from sklearn.linear_model import LogisticRegression

# 訓練資料
y = InputDataSet.iloc[:, 1]
X = InputDataSet.iloc[:, 2:3]

clf = LogisticRegression()
clf.fit(X, y)

model_bin = pickle.dumps(clf)

OutputDataSet = pd.DataFrame({"ModelName": ["HighValue_Logistic"], "ModelBinary": [model_bin]})
';

    INSERT INTO dbo.ML_SimpleModel (ModelName, ModelBinary)
    EXEC sp_execute_external_script
        @language = N'Python',
        @script = @PythonScript,
        @input_data_1 = N'SELECT ID, Label, TotalQty FROM dbo.vw_Training_Data',
        @input_data_1_name = N'InputDataSet',
        @output_data_1_name = N'OutputDataSet';
        
    PRINT N'>> 模型訓練完成。';
END;
GO

-- =============================================
-- 4. 實際應用預測程序 (Application)
-- =============================================
CREATE PROCEDURE dbo.sp_Predict_NewOrders
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @ModelBinary VARBINARY(MAX) = (SELECT ModelBinary FROM dbo.ML_SimpleModel WHERE ModelName = 'HighValue_Logistic');
    
    -- 防呆檢查
    IF @ModelBinary IS NULL
    BEGIN
        RAISERROR(N'模型尚未建立，請先執行 sp_Train_Model', 16, 1);
        RETURN;
    END

    DECLARE @PythonScript NVARCHAR(MAX) = N'
import pandas as pd
import pickle
model = pickle.loads(model_bin)
X_new = InputDataSet[["TotalQty"]]
predicted = model.predict(X_new)
proba = model.predict_proba(X_new)[:, 1]

# 確保欄位順序與 SQL 定義一致
OutputDataSet = pd.DataFrame({
    "OrderID": InputDataSet["OrderID"],
    "CustomerName": InputDataSet["CustomerName"],
    "PredictedLabel": predicted,
    "Probability": proba
})
';

    TRUNCATE TABLE dbo.PredictionResults;

    INSERT INTO dbo.PredictionResults (OrderID, CustomerName, PredictedLabel, Probability)
    EXEC sp_execute_external_script
        @language = N'Python',
        @script = @PythonScript,
        @input_data_1 = N'SELECT OrderID, CustomerName, TotalQty FROM dbo.NewOrders',
        @input_data_1_name = N'InputDataSet',
        @output_data_1_name = N'OutputDataSet',
        @params = N'@model_bin VARBINARY(MAX)',
        @model_bin = @ModelBinary;

    SELECT * FROM dbo.PredictionResults;
END;
GO

-- =============================================
-- 5. 準確率驗證程序 (Evaluation)
-- =============================================
CREATE PROCEDURE dbo.sp_Evaluate_Accuracy
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @ModelBinary VARBINARY(MAX) = (SELECT ModelBinary FROM dbo.ML_SimpleModel WHERE ModelName = 'HighValue_Logistic');

    -- 防呆檢查
    IF @ModelBinary IS NULL
    BEGIN
        RAISERROR(N'模型尚未建立，請先執行 sp_Train_Model', 16, 1);
        RETURN;
    END

    DECLARE @PythonScript NVARCHAR(MAX) = N'
import pandas as pd
import pickle
model = pickle.loads(model_bin)
X_test = InputDataSet[["TotalQty"]]
predicted = model.predict(X_test)

OutputDataSet = pd.DataFrame({
    "CustomerName": InputDataSet["CustomerName"],
    "ActualLabel": InputDataSet["ActualLabel"],
    "PredictedLabel": predicted
})
';

    CREATE TABLE #EvalResults (CustomerName NVARCHAR(50), ActualLabel INT, PredictedLabel INT);

    INSERT INTO #EvalResults
    EXEC sp_execute_external_script
        @language = N'Python',
        @script = @PythonScript,
        @input_data_1 = N'SELECT CustomerName, TotalQty, ActualLabel FROM dbo.ValidationData',
        @input_data_1_name = N'InputDataSet',
        @output_data_1_name = N'OutputDataSet',
        @params = N'@model_bin VARBINARY(MAX)',
        @model_bin = @ModelBinary;

    -- 顯示結果
    SELECT *, CASE WHEN ActualLabel = PredictedLabel THEN 'V' ELSE 'X' END AS [是否正確] FROM #EvalResults;

    -- 顯示統計
    SELECT 
        COUNT(*) AS [總筆數],
        CAST(SUM(CASE WHEN ActualLabel = PredictedLabel THEN 1 ELSE 0 END) AS FLOAT) / COUNT(*) * 100 AS [正確率(%)],
        CAST(SUM(CASE WHEN ActualLabel <> PredictedLabel THEN 1 ELSE 0 END) AS FLOAT) / COUNT(*) * 100 AS [錯誤率(%)]
    FROM #EvalResults;

    DROP TABLE #EvalResults;
END;
GO

-- =============================================
-- 6. 執行所有步驟
-- =============================================
PRINT N'=== 步驟1：訓練模型 ===';
EXEC dbo.sp_Train_Model;

PRINT N'=== 步驟2：實際應用預測（無答案） ===';
EXEC dbo.sp_Predict_NewOrders; 

PRINT N'=== 步驟3：模型準確率驗證（有答案） ===';
EXEC dbo.sp_Evaluate_Accuracy;
GO

USE CinemaDB_1258006; -- 請確認這裡與 app.py 裡的資料庫名稱一致
GO
---- Week 15：網站用檢視表
-- 建立顧客分析用的檢視表
CREATE OR ALTER VIEW dbo.vw_Customer_Features AS
SELECT 
    C.cID,
    C.cName,
    -- 把 'Y' 轉成 1、'N' 轉成 0，方便程式判斷
    CASE WHEN C.isMember = 'Y' THEN 1 ELSE 0 END AS isMember_Int,
    -- 計算這個人買了幾張票
    COUNT(T.ticketID) AS TicketCount
FROM Customer C
LEFT JOIN Ticket T ON C.cID = T.cID
GROUP BY C.cID, C.cName, C.isMember;
GO

-- 測試一下有沒有成功
SELECT * FROM dbo.vw_Customer_Features;
GO