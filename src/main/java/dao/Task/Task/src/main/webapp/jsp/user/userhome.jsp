<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ホーム画面</title>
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

/* 管理者情報 */
.user-info {
    width: 100%;
    text-align: right;
    font-size: 0.95em;
    margin: 10px 20px 20px 0;
}

.user-info p {
    margin: 0 0 5px 0; /* 下に余白 */
    color: #333;
    font-weight: bold;
}

.user-info a.logout-btn {
    background-color: rgba(255,111,0,0.2);
    padding: 6px 12px;
    border-radius: 5px;
    color: #fff;
    text-decoration: none;
    font-weight: bold;
    transition: background 0.3s;
    white-space: nowrap;
}

.user-info a.logout-btn:hover {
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
    max-width: 1000px;
    margin: 0 auto;
}

.card {
    background-color: #fff3e0;
    border-radius: 12px;
    box-shadow: 0 6px 18px rgba(0,0,0,0.12);
    padding: 25px 20px;
    width: 240px;
    text-align: center;
    transition: transform 0.3s, box-shadow 0.3s;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
    min-height: 180px;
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
    white-space: normal;
    word-break: break-word;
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
   レスポンシブ対応
================================= */
@media screen and (max-width: 768px) {
    .card-container {
        flex-wrap: nowrap;
        justify-content: space-between;
        gap: 10px;
    }
    .card {
        flex-grow: 1;
        width: auto;
        min-width: 160px;
        max-width: 30%;
        margin: 0;
        padding: 15px 10px;
        min-height: auto;
    }
}
</style>
</head>
<body>

<h1>ホーム画面</h1>
<p></p>
<div class="user-info">
  <p>  ${employee.name} 様ログイン中</p>
    <a href="/Task/logout" class="logout-btn">ログアウト</a>
</div>

<div class="card-container">
    <div class="card">
        <h4>タスク登録</h4>
        <p>新しいタスクを登録します</p>
        <a href="/Task/userTaskAdd" class="btn">登録</a>
    </div>

    <div class="card">
        <h4>タスク編集</h4>
        <p>自身のタスクを編集します</p>
        <a href="/Task/userTaskEditSelect?employeeId=${employee.employeeId}" class="btn">編集</a>
    </div>

    <div class="card">
        <h4>タスク削除</h4>
        <p>自身のタスクを削除します</p>
        <a href="/Task/userTaskDelete?employeeId=${employee.employeeId}" class="btn">削除</a>
    </div>

    <div class="card">
        <h4>会員情報変更</h4>
        <p>会員情報の変更を行います</p>
        <a href="/Task/userEdit" class="btn">変更</a>
    </div>
</div>

</body>
</html>
