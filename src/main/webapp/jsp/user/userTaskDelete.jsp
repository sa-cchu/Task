<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ユーザータスク削除画面</title>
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
    max-width: 1000px;
    margin: 30px auto;
    background-color: #fff3e0;
    border-radius: 12px;
    box-shadow: 0 6px 18px rgba(0,0,0,0.12);
    padding: 30px;
}

/* テーブル */
.table-wrapper {
    max-height: 400px;
    overflow-x: auto;
    overflow-y: auto;
    border-radius: 12px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    margin-bottom: 20px;
}

.task-table {
    width: 100%;
    border-collapse: collapse;
    table-layout: fixed;
}

.task-table thead th {
    position: sticky;
    top: 0;
    background-color: #ffb74d;
    color: #fff;
    font-weight: bold;
    text-align: left;
    z-index: 2;
}

.task-table th, .task-table td {
    padding: 10px;
    border: 1px solid #ddd;
    word-break: break-word;
}

/* 削除ボタン */
.task-table button {
    background-color: #f44336;
    color: #fff;
    padding: 6px 12px;
    border: none;
    border-radius: 5px;
    cursor: pointer;
    transition: background 0.3s;
}

.task-table button:hover {
    background-color: #d32f2f;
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
    <h1>ユーザータスク削除</h1>
    <div class="user-info">
        <p>${employee.name}様ログイン中</p>
        <a href="/Task/logout" class="logout-link">ログアウト</a>
    </div>
</header>

<main>
    <div class="card-container">

        <!-- エラー表示 -->
        <c:if test="${errorMsg != null && errorMsg.size() > 0}">
            <ul class="error-list">
                <c:forEach var="msg" items="${errorMsg}">
                    <li>${msg}</li>
                </c:forEach>
            </ul>
        </c:if>

        <c:if test="${deleteError != null}">
            <div class="error-single">
                <p>${deleteError}</p>
            </div>
        </c:if>

        <h2>タスク一覧</h2>
        <div class="table-wrapper">
            <table class="task-table">
                <thead>
                    <tr>
                        <th>プロジェクトID</th>
                        <th>タスク内容</th>
                        <th>期日</th>
                        <th>優先度</th>
                        <th>進捗</th>
                        <th>コメント</th>
                        <th>最終更新者</th>
                        <th>削除</th>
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
                                <form action="/Task/userTaskDelete" method="post">
                                    <input type="hidden" name="taskId" value="${m.taskId}">
                                    <button type="submit" onclick="return confirm('本当に削除してもよろしいですか？');">削除</button>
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
