<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ユーザータスク編集画面</title>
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
    max-width: 900px;
    margin: 30px auto;
    background-color: #fff3e0;
    border-radius: 12px;
    box-shadow: 0 6px 18px rgba(0,0,0,0.12);
    padding: 30px;
}

/* テーブル */
.card-container table {
    width: 100%;
    border-collapse: collapse;
    margin-bottom: 20px;
}

.card-container th, .card-container td {
    padding: 10px;
    border: 1px solid #ddd;
    text-align: left;
    word-break: break-word;
}

.card-container th {
    background-color: #ffb74d;
    color: #fff;
}

.card-container button {
    background: linear-gradient(135deg, #ff8f00, #ff6f00);
    color: #fff;
    border: none;
    padding: 6px 12px;
    border-radius: 6px;
    cursor: pointer;
    font-weight: bold;
    transition: all 0.3s;
}

.card-container button:hover {
    background: linear-gradient(135deg, #ff6f00, #ff8f00);
    transform: translateY(-2px);
    box-shadow: 0 4px 8px rgba(0,0,0,0.2);
}

/* 戻るリンク */
.back-link {
    text-align: center;
    margin-top: 15px;
}

.back-link a {
    text-decoration: none;
    color: #ff6f00;
    font-weight: bold;
}
</style>
</head>
<body>

<header>
    <h1>ユーザータスク編集</h1>
    <div class="user-info">
        <p>${employee.name}様ログイン中</p>
        <a href="/Task/logout" class="logout-link">ログアウト</a>
    </div>
</header>

<main>
    <div class="card-container">
        <h2>タスク編集一覧</h2>
        <div class="table-wrapper">
            <table>
                <thead>
                    <tr>
                        <th>プロジェクトID</th>
                        <th>タスク内容</th>
                        <th>期日</th>
                        <th>優先度</th>
                        <th>進捗</th>
                        <th>コメント</th>
                        <th>最終更新者</th>
                        <th>編集ボタン</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="m" items="${myTaskList}">
                        <tr>
                            <td>${m.projectId}</td>
                            <td>${m.taskDetail}</td>
                            <td>${m.taskLimit}</td>
                            <td>${m.taskImportance}</td>
                            <td>${m.taskProgress}</td>
                            <td>${m.comment}</td>
                            <td>${m.editor}</td>
                            <td>
                                <form action="/Task/userTaskEdit" method="get">
                                    <input type="hidden" name="taskId" value="${m.taskId}">
                                    <button type="submit">編集</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>

        <div class="back-link">
            <a href="/Task/jsp/user/userhome.jsp">ホーム画面に戻る</a>
        </div>
    </div>
</main>

</body>
</html>
