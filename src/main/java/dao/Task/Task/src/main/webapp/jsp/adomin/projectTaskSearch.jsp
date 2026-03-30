<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>プロジェクトタスク検索画面</title>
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

/* プロジェクト一覧テーブル */
.project-table-wrapper {
    max-width: 100%;
    overflow-x: auto;
    margin-bottom: 30px;
    border-radius: 12px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    background-color: #fff;
}

.project-table {
    width: 100%;
    border-collapse: collapse;
    table-layout: fixed;
}

.project-table th, .project-table td {
    padding: 10px;
    border: 1px solid #ddd;
    text-align: left;
    white-space: nowrap;
    vertical-align: middle;
}

.project-table th {
    background-color: #ffb74d;
    color: #fff;
    font-weight: bold;
}

/* 列幅調整 */
.project-table th:nth-child(1), .project-table td:nth-child(1) { width: 120px; }
.project-table th:nth-child(2), .project-table td:nth-child(2) { width: 250px; }
.project-table th:nth-child(3), .project-table td:nth-child(3) { width: 150px; }
.project-table th:nth-child(4), .project-table td:nth-child(4) { width: 120px; }
.project-table th:nth-child(5), .project-table td:nth-child(5) { width: 120px; }
.project-table th:nth-child(6), .project-table td:nth-child(6) { width: 100px; }

/* カード風フォーム */
.card-container {
    max-width: 800px;
    margin: 0 auto 30px auto;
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

.card-container p {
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

.card-container input[type="text"] {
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

/* 検索結果テーブル */
.result-table-wrapper {
    max-width: 100%;
    overflow-x: auto;
    margin-bottom: 30px;
    border-radius: 12px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    background-color: #fff;
}

.result-table {
    width: 100%;
    border-collapse: collapse;
    table-layout: fixed;
}

.result-table th, .result-table td {
    padding: 10px;
    border: 1px solid #ddd;
    text-align: left;
    vertical-align: middle;
}

.result-table th {
    background-color: #ffb74d;
    color: #fff;
    font-weight: bold;
}

/* 列幅調整（検索結果） */
.result-table th:nth-child(1), .result-table td:nth-child(1) { width: 80px; }  
.result-table th:nth-child(2), .result-table td:nth-child(2) { width: 120px; } 
.result-table th:nth-child(3), .result-table td:nth-child(3) { width: 100px; } 
.result-table th:nth-child(4), .result-table td:nth-child(4) { width: 200px; } 
.result-table th:nth-child(5), .result-table td:nth-child(5) { width: 100px; } 
.result-table th:nth-child(6), .result-table td:nth-child(6) { width: 80px; }  
.result-table th:nth-child(7), .result-table td:nth-child(7) { width: 80px; }  
.result-table th:nth-child(8), .result-table td:nth-child(8) { width: 200px; } 
.result-table th:nth-child(9), .result-table td:nth-child(9) { width: 120px; } 

.error-list {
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
</style>
</head>

<body>

<header>
    <h1>プロジェクトタスク検索</h1>
    <div class="user-info">
        <p>管理者：${employee.name }様ログイン中</p>
        <a href="/Task/logout" class="logout-link">ログアウト</a>
    </div>
</header>

<main>

<!-- プロジェクト一覧 -->
<div class="project-table-wrapper">
    <table class="project-table">
        <thead>
            <tr>
                <th>プロジェクトID</th>
                <th>プロジェクト名</th>
                <th>依頼会社</th>
                <th>受付日</th>
                <th>期日</th>
                <th>進捗</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="p" items="${projectList}">
                <tr>
                    <td>${p.projectId}</td>
                    <td>${p.projectName}</td>
                    <td>${p.client}</td>
                    <td>${p.receptionDate}</td>
                    <td>${p.projectLimit}</td>
                    <td>${p.projectProgress}</td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</div>

<!-- バリデーションエラー -->
<c:if test="${not empty errorMsg}">
    <ul class="error-list">
        <c:forEach var="msg" items="${errorMsg}">
            <li>${msg}</li>
        </c:forEach>
    </ul>
</c:if>

<!-- 検索フォーム -->
<div class="card-container">
    <h2 id="searchSection">プロジェクトタスク検索</h2>
    <p>下記のフォームより、検索したいプロジェクトIDを入力してください</p>
    <form action="/Task/projectTaskSearch#searchSection" method="post">
        <table>
            <tr>
                <th>プロジェクトID</th>
                <td><input type="text" name="projectId" placeholder="半角数字"></td>
            </tr>
        </table>
        <input type="submit" value="検索する">
    </form>
</div>

<!-- 検索結果 -->
<c:if test="${not empty tasks or searchError != null}">
    <c:if test="${not empty searchError}">
        <div class="error-list">
            <p>${searchError}</p>
        </div>
    </c:if>

    <c:if test="${not empty tasks}">
        <div class="result-table-wrapper">
            <table class="result-table">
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
        <script>
            document.getElementById('searchSection').scrollIntoView({behavior:'smooth'});
        </script>
    </c:if>
</c:if>

<div class="back-link">
    <a href="/Task/jsp/adomin/home.jsp">ホーム画面に戻る</a>
</div>

</main>

</body>
</html>
