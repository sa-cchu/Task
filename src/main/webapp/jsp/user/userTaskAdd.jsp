<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>タスク登録画面</title>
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
    max-width: 800px;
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
    text-align: left;
    border: 1px solid #ddd;
}

/* 入力フォーム */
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

/* エラー表示 */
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

.date-selects {
    display: flex;
    gap: 8px;
}

.date-selects select {
    flex: 1;
}

/* スクロール対応テーブル */
.table-wrapper {
    max-height: 300px;
    overflow-x: auto;
    overflow-y: auto;
    display: block;
    border-radius: 12px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.1);
}
.project-table thead th {
    position: sticky;
    top: 0;
    background-color: #ffb74d;
    color: #fff;
    font-weight: bold;
    padding: 12px 15px;
    z-index: 2;
}
</style>
</head>
<body>

<header>
    <h1>タスク登録</h1>
    <div class="user-info">
        <p>${employee.name}様ログイン中</p>
        <a href="/Task/logout" class="logout-link">ログアウト</a>
    </div>
</header>

<main>
    <div class="card-container">
        <h2>プロジェクト管理表</h2>
        <div class="table-wrapper">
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

        <c:if test="${errorMsg.size() > 0}">
            <ul class="error-list">
                <c:forEach var="msg" items="${errorMsg}">
                    <li>${msg}</li>
                </c:forEach>
            </ul>
        </c:if>

        <c:if test="${taskAddError != null}">
            <div class="error-single">
                <p>${taskAddError}</p>
            </div>
        </c:if>

        <h2>タスク登録フォーム</h2>
        <p>下記のフォームより、タスク情報を入力してください</p>

        <form action="/Task/userTaskAdd" method="post">
            <table>
                <tr>
                    <th>プロジェクトID</th>
                    <td><input type="text" name="projectId" placeholder="半角数字"></td>
                </tr>
                <tr>
                    <th>タスク内容</th>
                    <td><input type="text" name="taskDetail" placeholder="1~10文字以内"></td>
                </tr>
                <tr>
                    <th>期日</th>
                    <td>
                        <div class="date-selects">
                            <select name="limitYear" required>
                                <option value="" disabled selected>年</option>
                                <c:forEach var="y" begin="2020" end="2030">
                                    <option value="${y}">${y}年</option>
                                </c:forEach>
                            </select>
                            <select name="limitMonth" required>
                                <option value="" disabled selected>月</option>
                                <c:forEach var="m" begin="1" end="12">
                                    <option value="${m}">${m}月</option>
                                </c:forEach>
                            </select>
                            <select name="limitDay" required>
                                <option value="" disabled selected>日</option>
                                <c:forEach var="d" begin="1" end="31">
                                    <option value="${d}">${d}日</option>
                                </c:forEach>
                            </select>
                        </div>
                    </td>
                </tr>
                <tr>
                    <th>優先度</th>
                    <td>
                        <fieldset>
                            <legend>優先度を選択</legend>
                            <input type="radio" id="taskImportance1" name="taskImportance" value="高" required>
                            <label for="taskImportance1">高</label>
                            <input type="radio" id="taskImportance2" name="taskImportance" value="中">
                            <label for="taskImportance2">中</label>
                            <input type="radio" id="taskImportance3" name="taskImportance" value="低">
                            <label for="taskImportance3">低</label>
                        </fieldset>
                    </td>
                </tr>
            </table>
            <input type="hidden" name="employeeId" value="${employee.employeeId}">
            <input type="submit" value="登録">
        </form>

        <div class="back-link">
            <a href="/Task/jsp/user/userhome.jsp">ホーム画面に戻る</a>
        </div>
    </div>
</main>

</body>
</html>
