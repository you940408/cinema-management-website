import os
from flask import Flask, request, redirect, url_for, flash, render_template_string
import pyodbc

app = Flask(__name__)
app.secret_key = os.environ.get('FLASK_SECRET_KEY', 'dev-only-change-me')

# --- 資料庫連線設定 ---
conn_str = os.environ.get('CINEMA_DB_CONN', (
    r'DRIVER={ODBC Driver 17 for SQL Server};'
    r'SERVER=localhost;'
    r'DATABASE=CinemaDB_1258006;'
    r'Trusted_Connection=yes;'
))

def get_db_connection():
    conn = pyodbc.connect(conn_str)
    return conn

# ==========================================
#  HTML 樣板 (分為四個頁面)
# ==========================================

# 共用的 CSS 與 導覽列 (避免重複寫)
BASE_HEAD = """
<!DOCTYPE html>
<html lang="zh-TW">
<head>
    <meta charset="UTF-8">
    <title>影城管理系統</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>body { background-color: #f8f9fa; padding-top: 20px; }</style>
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark fixed-top">
        <div class="container">
            <a class="navbar-brand" href="/">🎬 影城管理系統</a>
            <div class="navbar-nav">
                <a class="nav-link" href="/movies">電影列表</a>
                <a class="nav-link" href="/customers">顧客分析</a>
            </div>
        </div>
    </nav>
    <div class="container mt-5 pt-4">
"""

BASE_FOOTER = """
    </div>
</body>
</html>
"""

# 1. 首頁 (Dashboard)
HOME_HTML = BASE_HEAD + """
    <div class="p-5 mb-4 bg-light rounded-3 shadow-sm text-center">
        <h1 class="display-4 fw-bold">歡迎回來，管理員</h1>
        <p class="lead">請選擇您要執行的作業項目：</p>
        <hr class="my-4">
        <div class="d-grid gap-3 d-sm-flex justify-content-sm-center">
            <a class="btn btn-primary btn-lg px-4 gap-3" href="/movies">
                🎥 管理電影資料 (CRUD)
            </a>
            <a class="btn btn-info btn-lg px-4 text-white" href="/customers">
                📊 查看顧客分析 (Analysis)
            </a>
        </div>
    </div>
""" + BASE_FOOTER

# 2. 電影列表頁 (包含刪除按鈕)
MOVIES_HTML = BASE_HEAD + """
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h2>🎥 電影資料列表</h2>
        <a href="/add_movie" class="btn btn-success">➕ 新增電影</a>
    </div>

    {% with messages = get_flashed_messages(with_categories=true) %}
        {% if messages %}
            {% for category, message in messages %}
                <div class="alert alert-{{ category }}">{{ message }}</div>
            {% endfor %}
        {% endif %}
    {% endwith %}

    <div class="card shadow-sm">
        <div class="card-body">
            <table class="table table-hover align-middle">
                <thead class="table-dark">
                    <tr>
                        <th>ID</th>
                        <th>片名</th>
                        <th>片長 (分)</th>
                        <th>類型</th>
                        <th>操作</th>
                    </tr>
                </thead>
                <tbody>
                    {% for movie in movies %}
                    <tr>
                        <td>{{ movie.mID }}</td>
                        <td>{{ movie.mName }}</td>
                        <td>{{ movie.duration }}</td>
                        <td>{{ movie.genre }}</td>
                        <td>
                            <a href="/edit_movie/{{ movie.mID }}" class="btn btn-sm btn-warning">編輯</a>
                            <form action="/delete_movie/{{ movie.mID }}" method="POST" style="display:inline;">
                                <button type="submit" class="btn btn-sm btn-danger" onclick="return confirm('確定要刪除嗎？')">刪除</button>
                            </form>
                        </td>
                    </tr>
                    {% endfor %}
                </tbody>
            </table>
        </div>
    </div>
    <div class="mt-3">
        <a href="/" class="btn btn-secondary">↩️ 返回首頁</a>
    </div>
""" + BASE_FOOTER

# 3. 新增電影頁
ADD_HTML = BASE_HEAD + """
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card shadow">
                <div class="card-header bg-primary text-white">
                    <h4 class="mb-0">➕ 新增電影</h4>
                </div>
                <div class="card-body">
                    <form action="/add_movie" method="post">
                        <div class="mb-3">
                            <label>電影編號 (ID)</label>
                            <input type="number" name="mID" class="form-control" required>
                        </div>
                        <div class="mb-3">
                            <label>片名</label>
                            <input type="text" name="mName" class="form-control" required>
                        </div>
                        <div class="mb-3">
                            <label>片長 (分鐘)</label>
                            <input type="number" name="duration" class="form-control" required>
                        </div>
                        <div class="mb-3">
                            <label>類型</label>
                            <input type="text" name="genre" class="form-control" required>
                        </div>
                        <div class="d-grid gap-2">
                            <button type="submit" class="btn btn-primary">確認儲存</button>
                            <a href="/movies" class="btn btn-secondary">取消返回</a>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
""" + BASE_FOOTER

# 4. 編輯電影頁
EDIT_HTML = BASE_HEAD + """
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card shadow">
                <div class="card-header bg-warning">
                    <h4 class="mb-0">✏️ 編輯電影</h4>
                </div>
                <div class="card-body">
                    <form method="post">
                        <div class="mb-3">
                            <label>片名</label>
                            <input type="text" name="mName" class="form-control" value="{{ movie.mName }}" required>
                        </div>
                        <div class="mb-3">
                            <label>片長 (分鐘)</label>
                            <input type="number" name="duration" class="form-control" value="{{ movie.duration }}" required>
                        </div>
                        <div class="mb-3">
                            <label>類型</label>
                            <input type="text" name="genre" class="form-control" value="{{ movie.genre }}" required>
                        </div>
                        <div class="d-grid gap-2">
                            <button type="submit" class="btn btn-primary">更新資料</button>
                            <a href="/movies" class="btn btn-secondary">取消返回</a>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
""" + BASE_FOOTER

# 5. 顧客分析頁
CUSTOMERS_HTML = BASE_HEAD + """
    <h2 class="mb-3">📊 顧客價值分析</h2>
    
    <div class="alert alert-info">
        <strong>系統說明：</strong> 此頁面自動整合購票紀錄，並標示出潛在 VIP 客戶（非會員但購票 >= 3 次）。
    </div>

    <div class="card shadow-sm">
        <div class="card-body">
            <table class="table table-hover">
                <thead class="table-light">
                    <tr>
                        <th>顧客ID</th>
                        <th>姓名</th>
                        <th>會員狀態</th>
                        <th>累積購票數</th>
                        <th>AI 系統建議</th>
                    </tr>
                </thead>
                <tbody>
                    {% for c in customers %}
                    <tr>
                        <td>{{ c.cID }}</td>
                        <td>{{ c.cName }}</td>
                        <td>
                            {% if c.isMember_Int == 1 %} <span class="badge bg-success">正式會員</span>
                            {% else %} <span class="badge bg-secondary">非會員</span> {% endif %}
                        </td>
                        <td>{{ c.TicketCount }}</td>
                        <td>
                            {% if c.isMember_Int == 0 and c.TicketCount >= 3 %}
                                <span class="text-danger fw-bold">🔥 強力推薦招募 (潛在VIP)</span>
                            {% elif c.isMember_Int == 1 %}
                                <span class="text-success">已是忠實客戶</span>
                            {% else %}
                                <span class="text-muted">持續觀察</span>
                            {% endif %}
                        </td>
                    </tr>
                    {% endfor %}
                </tbody>
            </table>
        </div>
    </div>
    <div class="mt-3">
        <a href="/" class="btn btn-secondary">↩️ 返回首頁</a>
    </div>
""" + BASE_FOOTER

# ==========================================
#  路由設定 (邏輯部分)
# ==========================================

@app.route('/')
def index():
    return render_template_string(HOME_HTML)

@app.route('/movies')
def movies():
    conn = get_db_connection()
    cursor = conn.cursor()
    cursor.execute("SELECT * FROM Movie")
    movies = cursor.fetchall()
    conn.close()
    return render_template_string(MOVIES_HTML, movies=movies)

@app.route('/add_movie', methods=['GET', 'POST'])
def add_movie():
    if request.method == 'POST':
        try:
            mID = request.form['mID']
            mName = request.form['mName']
            duration = request.form['duration']
            genre = request.form['genre']
            
            conn = get_db_connection()
            cursor = conn.cursor()
            cursor.execute("INSERT INTO Movie VALUES (?, ?, ?, ?)", (mID, mName, duration, genre))
            conn.commit()
            conn.close()
            flash('✅ 電影新增成功！', 'success')
            return redirect(url_for('movies')) # 新增完回到列表
        except Exception as e:
            flash(f'❌ 新增失敗：{e}', 'danger')
            
    return render_template_string(ADD_HTML)

@app.route('/delete_movie/<int:id>', methods=['POST'])
def delete_movie(id):
    try:
        conn = get_db_connection()
        cursor = conn.cursor()
        cursor.execute("DELETE FROM Movie WHERE mID = ?", (id,))
        conn.commit()
        conn.close()
        flash('🗑️ 電影已刪除！', 'success')
    except Exception as e:
        flash(f'⚠️ 刪除失敗 (可能有關聯場次)：{e}', 'danger')
        
    return redirect(url_for('movies')) # 刪除完回到列表

@app.route('/edit_movie/<int:id>', methods=['GET', 'POST'])
def edit_movie(id):
    conn = get_db_connection()
    cursor = conn.cursor()

    if request.method == 'POST':
        mName = request.form['mName']
        duration = request.form['duration']
        genre = request.form['genre']
        cursor.execute("UPDATE Movie SET mName = ?, duration = ?, genre = ? WHERE mID = ?", (mName, duration, genre, id))
        conn.commit()
        conn.close()
        flash('✏️ 電影資料已更新！', 'success')
        return redirect(url_for('movies')) # 修改完回到列表

    cursor.execute("SELECT * FROM Movie WHERE mID = ?", (id,))
    movie = cursor.fetchone()
    conn.close()
    return render_template_string(EDIT_HTML, movie=movie)

@app.route('/customers')
def customers():
    conn = get_db_connection()
    cursor = conn.cursor()
    try:
        cursor.execute("SELECT * FROM vw_Customer_Features")
        customers = cursor.fetchall()
    except:
        customers = []
        flash("注意：資料庫尚未建立 vw_Customer_Features，無法顯示資料。", "warning")
    conn.close()
    return render_template_string(CUSTOMERS_HTML, customers=customers)

if __name__ == '__main__':
    app.run(debug=True, port=5000)