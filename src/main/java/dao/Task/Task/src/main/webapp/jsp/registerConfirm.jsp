<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri = "http://java.sun.com/jsp/jstl/core" prefix = "c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>登録内容確認画面</title>
<style>
body {
    font-family: Arial, sans-serif;
    background-color: #f9f9f9;
    margin: 20px;
}

/* ヘッダー風h1 */
h1 {
    background: linear-gradient(to right, #ff6f00, #ff8f00);
    color: #fff;
    padding: 20px 0;
    margin: 0 0 15px 0;
    font-size: 2em;
    text-align: center;
    letter-spacing: 0.05em;
    box-shadow: 0 4px 6px rgba(0,0,0,0.15);
    border-radius: 0 0 10px 10px;
}

/* サブタイトル */
h2 {
    text-align: center;
    color: #ff6f00;
    font-size: 1.5em;
    margin-top: 15px;
    margin-bottom: 5px;
}

/* サブ説明文 */
p.subtitle {
    text-align: center;
    color: #555;
    margin-bottom: 20px;
    font-size: 0.95em;
}

/* フォーム全体をカード風に */
form {
    background-color: #fff3e0;
    max-width: 450px;
    margin: 0 auto 20px auto;
    padding: 25px 20px;
    border-radius: 12px;
    box-shadow: 0 6px 18px rgba(0,0,0,0.12);
    box-sizing: border-box;
}

table {
    width: 100%;
    border-collapse: separate;
    border-spacing: 0 10px;
}

th {
    text-align: left;
    padding-right: 10px;
    width: 35%;
    vertical-align: middle;
    color: #ff6f00;
}

td {
    padding: 5px 0;
}

/* 登録ボタン */
input[type="submit"] {
    display: block;
    width: 100%;
    padding: 10px 0;
    background: linear-gradient(135deg, #ff8f00, #ff6f00);
    color: #fff;
    font-weight: bold;
    border: none;
    border-radius: 8px;
    cursor: pointer;
    transition: all 0.3s;
    margin-top: 15px;
}

input[type="submit"]:hover {
    background: linear-gradient(135deg, #ff6f00, #ff8f00);
    transform: translateY(-2px);
    box-shadow: 0 6px 12px rgba(0,0,0,0.2);
}

/* 戻るリンク */
p a {
    text-decoration: none;
    color: #ff6f00;
    font-weight: bold;
}

p a:hover {
    text-decoration: underline;
}

</style>
</head>
<body>

<h1>新規会員登録</h1>
<h2>登録内容確認</h2>
<p class="subtitle">下記の内容がよろしければ、登録ボタンを押してください</p>

<form action="/Task/registerConfirm" method="post">
    <table>
        <tr>
            <th>ログインID</th>
            <td>
                <input type="hidden" name="loginId" value="${employee.loginId}">${employee.loginId}
            </td>
        </tr>
        <tr>
            <th>パスワード</th>
            <td>
                <input type="hidden" name="password" value="${employee.password}">${employee.password}
            </td>
        </tr>
        <tr>
            <th>お名前</th>
            <td>
                <input type="hidden" name="name" value="${employee.name}">${employee.name}
            </td>
        </tr>
    </table>
    <input type="submit" value="登録">
</form>

<p style="text-align: center;"><a href="/Task/register">入力画面に戻る</a></p>

</body>
</html>
