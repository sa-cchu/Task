<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>タスク編集画面</title>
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

/* テーブル */


/* 列幅調整 */
.task-table th:nth-child(1), .task-table td:nth-child(1) { width: 80px; }  /* タスクID */
.task-table th:nth-child(2), .task-table td:nth-child(2) { width: 120px; } /* プロジェクトID */
.task-table th:nth-child(3), .task-table td:nth-child(3) { width: 100px; } /* 社員番号 */
.task-table th:nth-child(4), .task-table td:nth-child(4) { width: 200px; } /* 内容 */
.task-table th:nth-child(5), .task-table td:nth-child(5) { width: 100px; } /* 期日 */
.task-table th:nth-child(6), .task-table td:nth-child(6) { width: 80px; }  /* 優先度 */
.task-table th:nth-child(7), .task-table td:nth-child(7) { width: 80px; }  /* 進捗 */
.task-table th:nth-child(8), .task-table td:nth-child(8) { width: 200px; } /* コメント */
.task-table th:nth-child(9), .task-table td:nth-child(9) { width: 120px; } /* 最終更新者 */

/* フォームカード風 */
.card-container {
    max-width: 800px;
    margin: 30px auto;
    background-color: #fff3e0;
    border-radius: 12px;.table-wrapper {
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
    background-color: #ffb74d; /* ヘッダー背景を必ず指定 */
    color: #fff;
    font-weight: bold;
    text-align: left;
    z-index: 2; /* 他の要素より前面に */
}
    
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
</style>
</head>
<body>

<header>
    <h1>タスク編集</h1>
    <div class="user-info">
        <p>管理者：${employee.name }様ログイン中</p>
        <a href="/Task/logout" class="logout-link">ログアウト</a>
    </div>
</header>

<main>
    <div class="card-container">
        <h2>タスク管理表</h2>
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
                    <c:forEach var="t" items="${taskList}">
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

        <!-- エラー表示 -->
        <c:if test="${errorMsg != null && errorMsg.size() > 0}">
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

        <h2>タスク編集フォーム</h2>
        <p>下記のフォームより、必要項目を入力して編集してください</p>

        <form action="/Task/taskEdit" method="post"onsubmit="return confirm('本当に編集しますか？');">
            <table>
                <tr>
                    <th>タスクID</th>
                    <td><input type="text" name="editTaskId" placeholder="半角数字"></td>
                </tr>
                <tr>
                    <th>期日</th>
                    <td>
                        <div class="date-selects">
                            <select name="limitYear">
                                <option value="" selected>年</option>
                                <c:forEach var="y" begin="2020" end="2030">
                                    <option value="${y}">${y}年</option>
                                </c:forEach>
                            </select>
                            <select name="limitMonth">
                                <option value="" selected>月</option>
                                <c:forEach var="m" begin="1" end="12">
                                    <option value="${m}">${m}月</option>
                                </c:forEach>
                            </select>
                            <select name="limitDay">
                                <option value="" selected>日</option>
                                <c:forEach var="d" begin="1" end="31">
                                    <option value="${d}">${d}日</option>
                                </c:forEach>
                            </select>
                        </div>
                    </td>
                </tr>
                <tr>
                    <th>進捗</th>
                    <td>
                        <fieldset>
                            <legend>進捗を選択</legend>
                            <input type="radio" id="task1" name="editTaskProgress" value="未着手" required>
                            <label for="task1">未着手</label>
                            <input type="radio" id="task2" name="editTaskProgress" value="作業中">
                            <label for="task2">作業中</label>
                            <input type="radio" id="task3" name="editTaskProgress" value="完了">
                            <label for="task3">完了</label>
                        </fieldset>
                    </td>
                </tr>
                <tr>
                    <th>コメント</th>
                    <td><input type="text" name="comment"></td>
                </tr>
            </table>

            <input type="hidden" name="editor" value="${employee.employeeId}">
            <input type="submit" value="編集する">
        </form>

        <div class="back-link">
            <a href="/Task/jsp/adomin/home.jsp">ホーム画面に戻る</a>
        </div>
    </div>
</main>

</body>
</html>
