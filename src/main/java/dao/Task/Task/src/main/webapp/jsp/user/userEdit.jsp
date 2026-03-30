<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>会員情報編集画面</title>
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
}

.card-container h2 {
    color: #ff6f00;
    text-align: center;
    margin-bottom: 20px;
}

/* フォーム */
form table {
    width: 100%;
    border-collapse: collapse;
    margin-bottom: 15px;
}

form th {
    text-align: left;
    padding: 10px;
    width: 30%;
    color: #ff6f00;
}

form td {
    padding: 10px;
}

input[type="text"] {
    width: 100%;
    padding: 10px 12px;
    border-radius: 8px;
    border: 1px solid #ccc;
    box-sizing: border-box;
    font-size: 0.95em;
    transition: border 0.3s;
}

input[type="text"]:focus {
    border-color: #ff8f00;
    outline: none;
}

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

/* エラー表示 */
.error-list, .error-single {
    background-color: #ffcdd2;
    color: #b71c1c;
    padding: 10px 15px;
    border-radius: 8px;
    margin-bottom: 15px;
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
    <h1>会員情報編集画面</h1>
    <div class="user-info">
        <p>${employee.name }様ログイン中</p>
        <a href="/Task/logout" class="logout-link">ログアウト</a>
    </div>
</header>

<main>
    <div class="card-container">
        <c:if test="${errorMsg.size() > 0}">
            <ul class="error-list">
                <c:forEach var="msg" items="${errorMsg}">
                    <li>${msg}</li>
                </c:forEach>
            </ul>
        </c:if>

        <c:if test="${editError != null}">
            <div class="error-single">
                <p>${editError}</p>
            </div>
        </c:if>

        <h2>変更内容入力</h2>
        <form action="/Task/userEdit" method="post">
            <table>
                <tr>
                    <th>お名前</th>
                    <td><input type="text" name="editName" placeholder="1~10文字"></td>
                </tr>
                <tr>
                    <th>パスワード</th>
                    <td><input type="text" name="editPassword" placeholder="8文字以上"></td>
                </tr>
            </table>
            <button type="submit" class="btn-submit">変更する（確認画面へ）</button>
        </form>

        <div class="back-link">
            <a href="/Task/jsp/user/userhome.jsp">ホーム画面に戻る</a>
        </div>
    </div>
</main>

</body>
</html>
