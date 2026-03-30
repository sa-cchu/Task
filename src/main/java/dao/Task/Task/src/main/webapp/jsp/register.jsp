<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri = "http://java.sun.com/jsp/jstl/core" prefix = "c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>新規登録画面</title>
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

/* エラーメッセージ */
.error-message {
    color: red;
    text-align: center;
    margin-bottom: 20px;
}

/* フォーム全体をカード風に */
form {
    background-color: #fff3e0;
    max-width: 400px;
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
    width: 30%;
    vertical-align: middle;
}

td input {
    width: 100%;
    padding: 8px;
    border-radius: 6px;
    border: 1px solid #ccc;
    box-sizing: border-box;
}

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

/* ログインリンク */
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
<h2>会員登録フォーム</h2>
<p class="subtitle">下記のフォームより、ユーザー情報を登録ください</p>

<c:if test="${errorMsg.size() > 0}">
    <div class="error-message">
        <ul>
        <c:forEach var="msg" items="${errorMsg}">
            <li>${msg}</li>
        </c:forEach>
        </ul>
    </div>
</c:if>

<c:if test="${registerError != null}">
    <div class="error-message">
        <p>${registerError}</p>
    </div>
</c:if>

<form action="/Task/register" method="post">
    <table>
        <tr>
            <th>ユーザーID</th>
            <td><input type="text" name="loginId" placeholder="1~8文字"></td>
        </tr>
        <tr>
            <th>パスワード</th>
            <td><input type="text" name="password" placeholder="8文字以上"></td>
        </tr>
        <tr>
            <th>お名前</th>
            <td><input type="text" name="name" placeholder="1~10文字"></td>
        </tr>
    </table>
    <input type="submit" value="登録">
</form>

<p style="text-align: center;"><a href="/Task/login">ログイン画面に戻る</a></p>

</body>
</html>
