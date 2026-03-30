<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>登録内容確認画面</title>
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

/* ===============================
   カードスタイル確認フォーム
================================= */
.form-card {
    background-color: #fff3e0;
    border-radius: 12px;
    box-shadow: 0 6px 18px rgba(0,0,0,0.12);
    padding: 30px 25px;
    max-width: 500px;
    margin: 30px auto;
}

.form-card h2 {
    color: #ff6f00;
    margin-bottom: 15px;
    font-size: 1.5em;
    text-align: center;
}

.form-card p.subtitle, .form-card p {
    text-align: center;
    color: #555;
    margin-bottom: 20px;
}

.form-card table {
    width: 100%;
    margin-bottom: 20px;
    border-collapse: separate;
    border-spacing: 0 10px;
}

.form-card th {
    text-align: left;
    padding-right: 10px;
    width: 120px;
}

.form-card td {
    background-color: #fff8f0;
    padding: 6px 10px;
    border-radius: 6px;
}

.btn-submit {
    display: block;
    background: linear-gradient(135deg, #ff8f00, #ff6f00);
    color: #fff;
    padding: 10px 0;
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
    <h1>メンバー追加登録</h1>
    <div class="user-info">
        <p>管理者：${employee.name} 様ログイン中</p>
        <a href="/Task/logout" class="logout-link">ログアウト</a>
    </div>
</header>

<main>
    <div class="form-card">
        <h2>登録内容確認</h2>
        <p>下記の内容がよろしければ、登録ボタンを押してください</p>

        <form action="/Task/addConfirm" method="post">
            <table>
                <tr>
                    <th>ログインID</th>
                    <td>
                        <input type="hidden" name="loginId" value="${addEmployee.loginId}">
                        ${addEmployee.loginId}
                    </td>
                </tr>
                <tr>
                    <th>パスワード</th>
                    <td>
                        <input type="hidden" name="password" value="${addEmployee.password}">
                        ${addEmployee.password}
                    </td>
                </tr>
                <tr>
                    <th>お名前</th>
                    <td>
                        <input type="hidden" name="name" value="${addEmployee.name}">
                        ${addEmployee.name}
                    </td>
                </tr>
            </table>

            <button type="submit" class="btn-submit">登録</button>
        </form>

        <p class="back-link">
            <a href="/Task/add">入力画面に戻る</a>
        </p>
    </div>
</main>

</body>
</html>
