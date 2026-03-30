<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>管理者ダッシュボード</title>
<style>
/* ===============================
   全体スタイル
================================= */
body {
    font-family: Arial, sans-serif;
    background-color: #f9f9f9;
    margin: 20px;
}

h1 {
  background: linear-gradient(to right, #ff6f00, #ff8f00);
  color: #fff;
  padding: 20px 0;
  margin: 0 0 10px 0; /* 下マージンを少し狭く */
  font-size: 2em;
  text-align: center;
  letter-spacing: 0.05em;
  box-shadow: 0 4px 6px rgba(0,0,0,0.15);
  border-radius: 0 0 10px 10px;
}

header .user-info {
    width: 100%;
    text-align: right;
    font-size: 0.95em;
    margin-top: 10px;
    margin-bottom: 20px;
}

header .user-info p {
    margin: 0 0 5px 0; /* 下に少しスペース */
    color: #333;
    font-weight: bold;
}

header .user-info a.logout-btn {
    background-color: rgba(255,111,0,0.2);
    padding: 6px 12px;
    border-radius: 5px;
    color: #fff;
    text-decoration: none;
    font-weight: bold;
    transition: background 0.3s;
    white-space: nowrap;
}

header .user-info a.logout-btn:hover {
    background-color: rgba(255,111,0,0.4);
}


/* ===============================
   ダッシュボード用カード
================================= */
.card-container {
  display: flex;
  flex-wrap: wrap;
  justify-content: center;
  gap: 25px;
  margin: 30px auto;
  max-width: 1200px;
}

.card {
  background-color: #fff3e0;
  border-radius: 12px;
  box-shadow: 0 6px 18px rgba(0,0,0,0.12);
  padding: 25px 20px;
  width: 280px;
  text-align: center;
  transition: transform 0.3s, box-shadow 0.3s;
  display: flex;
  flex-direction: column;
  justify-content: space-between;
  min-height: 200px;
  box-sizing: border-box;
}

.card:hover {
  transform: translateY(-5px);
  box-shadow: 0 12px 24px rgba(0,0,0,0.18);
}

.card h4 {
  color: #ff6f00;
  margin-bottom: 12px;
  font-size: 1.2em;
}

.card p {
  font-size: 0.95em;
  color: #555;
  margin-bottom: 18px;
  flex-grow: 1;
  word-break: break-word;
  white-space: normal;
}

/* ===============================
   カード内ボタン
================================= */
.btn {
  display: block;
  background: linear-gradient(135deg, #ff8f00, #ff6f00);
  color: #fff;
  padding: 10px 0;
  border-radius: 8px;
  font-weight: bold;
  text-decoration: none;
  margin: 6px 0;
  width: 100%;
  box-sizing: border-box;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
  transition: all 0.3s;
}

.btn:hover {
  background: linear-gradient(135deg, #ff6f00, #ff8f00);
  transform: translateY(-2px);
  box-shadow: 0 6px 12px rgba(0,0,0,0.2);
}

/* ===============================
   レスポンシブ対応（5枚一列） 
================================= */
@media screen and (max-width: 1024px) {
  .card-container {
    flex-wrap: wrap;
    gap: 20px;
  }
  .card {
    width: 220px;
    padding: 20px 15px;
  }
}

@media screen and (max-width: 768px) {
  .card-container {
    flex-wrap: nowrap;
    justify-content: space-between;
    gap: 10px;
    overflow-x: hidden;
  }
  .card {
    flex: 1 1 0;
    min-width: 0;
    width: auto;
    padding: 15px 10px;
    min-height: auto;
  }
}
</style>
</head>
<body>

<header>
    <h1>管理者ダッシュボード</h1>
    <div class="user-info">
      <p>管理者：${employee.name} 様ログイン中</p>
      <a href="/Task/logout" class="logout-btn">ログアウト</a>
    </div>
</header>

<main class="dashboard">

    <!-- 上段カード3つ -->
    <div class="card-container">
        <div class="card">
            <h4>メンバー管理</h4>
            <p>メンバー情報の編集・追加・削除を行います</p>
            <a href="/Task/add" class="btn">登録</a>
            <a href="/Task/edit" class="btn">編集</a>
            <a href="/Task/delete" class="btn">削除</a>
        </div>
        <div class="card">
            <h4>プロジェクト管理</h4>
            <p>プロジェクトの登録・編集・削除を行います</p>
            <a href="/Task/projectAdd" class="btn">登録</a>
            <a href="/Task/projectEdit" class="btn">編集</a>
            <a href="/Task/projectDelete" class="btn">削除</a>
        </div>
        <div class="card">
            <h4>タスク管理</h4>
            <p>タスクの登録・編集・削除を行います</p>
            <a href="/Task/taskAdd" class="btn">登録</a>
            <a href="/Task/taskEdit" class="btn">編集</a>
            <a href="/Task/taskDelete" class="btn">削除</a>
        </div>
    </div>

    <!-- 下段カード2つ -->
    <div class="card-container">
        <div class="card">
            <h4>プロジェクト検索</h4>
            <p>プロジェクトごとのタスクを検索します</p>
            <a href="/Task/projectTaskSearch" class="btn">検索</a>
        </div>
        <div class="card">
            <h4>ユーザー検索</h4>
            <p>ユーザーごとのタスクを検索します</p>
            <a href="/Task/userTaskSearch" class="btn">検索</a>
        </div>
    </div>

</main>

</body>
</html>
