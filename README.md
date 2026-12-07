# 🎬 影城管理系統 Cinema Management System

資料庫系統課程的個人期末專案（獨立完成）。以 **SQL Server** 設計影城的關聯式資料庫，並用 **Flask** 做成網頁管理介面，提供電影資料的新增、修改、刪除，以及顧客購票分析。

## 功能

- **電影資料管理（CRUD）**：新增、編輯、刪除電影，刪除失敗（例如還有關聯場次）時會顯示提示訊息
- **顧客價值分析**：整合購票紀錄，自動標示「非會員但購票 3 次以上」的潛在 VIP，提供招募會員的建議

## 截圖

| 首頁 | 電影列表 | 顧客分析 |
|---|---|---|
| ![首頁](screenshots/home.png) | ![電影列表](screenshots/movies.png) | ![顧客分析](screenshots/customers.png) |

## 資料庫設計

共 6 張主要資料表：

| 資料表 | 說明 |
|---|---|
| `Movie` | 電影（片名、片長、類型），片長須大於 0 |
| `Theater` | 影廳 |
| `Customer` | 顧客，含會員狀態（Y/N） |
| `PurchaseMethod` | 顧客的購票方式（多值屬性拆表） |
| `Showtime` | 場次，關聯電影與影廳，格式限 2D/3D |
| `Ticket` | 票券，同一場次座位不可重複（`UNIQUE(sID, seatNo)`） |

除了資料表，`schema.sql` 也包含：

- **預存程序**：依片名查場次、依會員身分統計購票數、依影廳查場次
- **觸發程序**：購票自動寫入 `TicketLog`；刪除電影時連動刪除場次與票券
- **交易控制**：以 `TRY...CATCH` 搭配 `ROLLBACK` 處理重複座位；示範 `READ UNCOMMITTED` 與 `READ COMMITTED` 的髒讀差異
- **檢視表**：`vw_Customer_Features` 計算每位顧客的購票數，供網頁分析使用
- **資料庫內機器學習**：用 `sp_execute_external_script` 在 SQL Server 中執行 Python，訓練邏輯迴歸模型並進行預測與準確率驗證（需安裝 SQL Server Machine Learning Services）

> 範例資料（電影、影廳、顧客姓名）皆為虛構的示範資料。

## 技術

- 後端：Python、Flask、pyodbc
- 資料庫：Microsoft SQL Server（T-SQL）
- 前端：Bootstrap 5、Jinja2 樣板

## 執行方式

1. 在 SQL Server 執行 `schema.sql`，建立資料庫 `CinemaDB_1258006` 與範例資料
2. 安裝套件：
   ```bash
   pip install -r requirements.txt
   ```
3. 啟動網站：
   ```bash
   python app.py
   ```
4. 開啟瀏覽器到 http://127.0.0.1:5000

預設使用 Windows 驗證連線本機 SQL Server（ODBC Driver 17）。若連線方式不同，可設定環境變數 `CINEMA_DB_CONN` 為自己的連線字串。

## 作者

陳佳君｜中山醫學大學 醫學資訊學系
