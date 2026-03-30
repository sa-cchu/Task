<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>情報変更完了</title>
<style>
body {
    font-family: Arial, sans-serif;
    background-color: #f9f9f9;
    margin: 20px;
}

h1 {
  background: linear-gradient(to right, #ff6f00, #ff8f00);
  color: #fff;
  padding: 20px 0;
  margin: 0 0 10px 0;
  font-size: 2em;
  text-align: center;
  letter-spacing: 0.05em;
  box-shadow: 0 4px 6px rgba(0,0,0,0.15);
  border-radius: 0 0 10px 10px;
}

.user-info {
    width: 100%;
    text-align: right;
    font-size: 0.95em;
    margin-top: 10px;
    margin-bottom: 20px;
}

.user-info p {
    margin: 0 0 5px 0;
    color: #333;
    font-weight: bold;
}

.user-info a.logout-link {
    background-color: rgba(255,111,0,0.2);
    padding: 6px 12px;
    border-radius: 5px;
    color: #fff;
    text-decoration: none;
    font-weight: bold;
    transition: background 0.3s;
}

.user-info a.logout-link:hover {
    background-color: rgba(255,111,0,0.4);
}

/* カード風コンテナ */
.card-container {
    max-width: 600px;
    margin: 30px auto;
    background-color: #fff3e0;
    border-radius: 12px;
    box-shadow: 0 6px 18px rgba(0,0,0,0.12);
    padding: 30px;
    text-align: center;
}

.card-container h2 {
    color: #ff6f00;
    margin-bottom: 20px;
}

/* ボタン */
.btn-home {
    display: inline-block;
    background: linear-gradient(135deg, #ff8f00, #ff6f00);
    color: #fff;
    padding: 12px 25px;
    border-radius: 8px;
    font-weight: bold;
    text-decoration: none;
    margin-top: 15px;
    transition: all 0.3s;
}

.btn-home:hover {
    background: linear-gradient(135deg, #ff6f00, #ff8f00);
    transform: translateY(-2px);
    box-shadow: 0 6px 12px rgba(0,0,0,0.2);
}
</style>
</head>

<body>

<header>
    <h1>情報変更完了</h1>
    <div class="user-info">
        <p>管理者：${employee.name}様ログイン中</p>
        <a href="/Task/logout" class="logout-link">ログアウト</a>
    </div>
</header>

<main>
    <div class="card-container">
        <h2>情報の変更が完了しました</h2>
        <a href="/Task/jsp/adomin/home.jsp" class="btn-home">ホーム画面に戻る</a>
    </div>
</main>

</body>
</html>
