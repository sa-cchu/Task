<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>変更確認画面</title>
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

/* テーブル */
.confirm-table {
    width: 100%;
    border-collapse: collapse;
    margin-bottom: 20px;
}

.confirm-table th {
    text-align: left;
    padding: 12px;
    color: #ff6f00;
    width: 30%;
}

.confirm-table td {
    padding: 12px;
}

/* ボタン */
.btn-submit {
    display: block;
    background: linear-gradient(135deg, #ff8f00, #ff6f00);
    color: #fff;
    padding: 12px 0;
    border-radius: 8px;
    font-weight: bold;
    text-decoration: none;
    margin: 10px 0;
    width: 100%;
    text-align: center;
    border: none;
    cursor: pointer;
    transition: all 0.3s;
}

.btn-submit:hover {
    background: linear-gradient(135deg, #ff6f00, #ff8f00);
    transform: translateY(-2px);
    box-shadow: 0 6px 12px rgba(0,0,0,0.2);
}

/* 戻るリンク */
.back-link {
    text-align: center;
    margin-top: 20px;
}

.back-link a {
    color: #ff6f00;
    text-decoration: none;
    font-weight: bold;
}

.back-link a:hover {
    text-decoration: underline;
}
</style>
</head>

<body>

<header>
    <h1>会員情報確認画面</h1>
    <div class="user-info">
        <p>管理者：${employee.name }様ログイン中</p>
        <a href="/Task/logout" class="logout-link">ログアウト</a>
    </div>
</header>

<main>
    <div class="card-container">
        <h2>変更内容確認</h2>
        <p>下記の内容でよろしければ、変更ボタンを押してください</p>
        <form action="/Task/editConfirm" method="post">
            <table class="confirm-table">
                <tr>
                    <th>ログインID</th>
                    <td><input type="hidden" name="editLoginId" value="${editLoginId}">${editLoginId}</td>
                </tr>
                <tr>
                    <th>変更後:お名前</th>
                    <td><input type="hidden" name="editName" value="${editName}">${editName}</td>
                </tr>
                <tr>
                    <th>変更後:パスワード</th>
                    <td><input type="hidden" name="editPassword" value="${editPassword}">${editPassword}</td>
                </tr>
            </table>
            <button type="submit" class="btn-submit">変更する</button>
        </form>
        <div class="back-link">
            <a href="/Task/edit">編集画面に戻る</a>
        </div>
    </div>
</main>

</body>
</html>
