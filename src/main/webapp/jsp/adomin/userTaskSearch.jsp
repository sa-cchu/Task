<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ユーザータスク検索画面</title>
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
.card-container {
    max-width: 900px;
    margin: 30px auto;
    background-color: #fff3e0;
    border-radius: 12px;
    box-shadow: 0 6px 18px rgba(0,0,0,0.12);
    padding: 30px;
}
.card-container h2 {
    color: #ff6f00;
    margin-bottom: 20px;
    text-align: center;
}
.card-container table {
    width: 100%;
    border-collapse: collapse;
    margin-bottom: 20px;
}
.card-container th, .card-container td {
    padding: 10px;
    border: 1px solid #ddd;
    text-align: left;
}
.card-container input[type="text"], .card-container select {
    width: 100%;
    padding: 8px;
    border-radius: 6px;
    border: 1px solid #ccc;
    box-sizing: border-box;
}
.card-container input[type="submit"] {
    display: block;
    width: 100%;
    background: linear-gradient(135deg, #ff8f00, #ff6f00);
    color: #fff;
    padding: 12px;
    border: none;
    border-radius: 8px;
    font-weight: bold;
    cursor: pointer;
    transition: all 0.3s;
}
.card-container input[type="submit"]:hover {
    background: linear-gradient(135deg, #ff6f00, #ff8f00);
    transform: translateY(-2px);
    box-shadow: 0 6px 12px rgba(0,0,0,0.2);
}
.error-list, .error-single {
    background-color: #ffcdd2;
    color: #b71c1c;
    padding: 10px 15px;
    border-radius: 8px;
    margin-bottom: 15px;
}
.back-link {
    text-align: center;
    margin-top: 15px;
}
.back-link a {
    text-decoration: none;
    color: #ff6f00;
    font-weight: bold;
}
.table-wrapper {
    max-height: 300px;
    overflow-y: auto;
    overflow-x: auto;
    border-radius: 12px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    margin-bottom: 20px;
}
.task-table {
    width: 100%;
    border-collapse: separate;
    border-spacing: 0;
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
/* 列幅調整 */
.task-table th:nth-child(1), .task-table td:nth-child(1) { width: 80px; }
.task-table th:nth-child(2), .task-table td:nth-child(2) { width: 120px; }
.task-table th:nth-child(3), .task-table td:nth-child(3) { width: 100px; }
.task-table th:nth-child(4), .task-table td:nth-child(4) { width: 200px; }
.task-table th:nth-child(5), .task-table td:nth-child(5) { width: 100px; }
.task-table th:nth-child(6), .task-table td:nth-child(6) { width: 80px; }
.task-table th:nth-child(7), .task-table td:nth-child(7) { width: 80px; }
.task-table th:nth-child(8), .task-table td:nth-child(8) { width: 200px; }
.task-table th:nth-child(9), .task-table td:nth-child(9) { width: 120px; }
</style>
</head>

<body>
<header>
    <h1>ユーザータスク検索</h1>
    <div class="user-info">
        <p>管理者：${employee.name }様ログイン中</p>
        <a href="/Task/logout" class="logout-link">ログアウト</a>
    </div>
</header>

<main>
<div class="card-container">
    <h2>社員一覧</h2>
    <div class="table-wrapper">
        <table class="task-table">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>ログインID</th>
                    <th>名前</th>
                    <th>権限</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="e" items="${employeeList}">
                    <tr>
                        <td>${e.employeeId}</td>
                        <td>${e.loginId}</td>
                        <td>${e.name}</td>
                        <td>${e.authority}</td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>

    <!-- 検索フォーム -->
    <h2 id="searchSection">ユーザータスク検索</h2>
    <p>下記のフォームより、検索したいユーザーIDを入力してください</p>
    <form action="/Task/userTaskSearch#searchResult" method="post">
        <table class="task-table">
            <tr>
                <th>社員番号</th>
                <td><input type="text" name="employeeId" placeholder="半角数字"></td>
            </tr>
        </table>
        <input type="submit" value="検索する">
    </form>

    <!-- バリデーションエラー -->
    <c:if test="${not empty errorMsg}">
        <ul class="error-list">
            <c:forEach var="msg" items="${errorMsg}">
                <li>${msg}</li>
            </c:forEach>
        </ul>
    </c:if>

    <!-- 検索結果 -->
    <c:if test="${not empty tasks or searchError != null}">
        <h2 id="searchResult">検索結果</h2>
        <div class="table-wrapper">
            <table class="task-table">
                <thead>
                    <tr>
                        <th>タスクID</th>
                        <th>プロジェクトID</th>
                        <th>社員番号</th>
                        <th>内容</th>
                        <th>期日</th>
                        <th>優先度</th>
                        <th>進捗</th>
                        <th>コメント</th>
                        <th>最終更新者</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="t" items="${tasks}">
                        <tr>
                            <td>${t.taskId}</td>
                            <td>${t.projectId}</td>
                            <td>${t.employeeId}</td>
                            <td>${t.taskDetail}</td>
                            <td>${t.taskLimit}</td>
                            <td>${t.taskImportance}</td>
                            <td>${t.taskProgress}</td>
                            <td>${t.comment}</td>
                            <td>${t.editor}</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
        <c:if test="${searchError != null}">
            <div class="error-single">
                <p>${searchError}</p>
            </div>
        </c:if>
    </c:if>

    <div class="back-link">
        <a href="/Task/jsp/adomin/home.jsp">ホーム画面に戻る</a>
    </div>
</div>
</main>
</body>
</html>
