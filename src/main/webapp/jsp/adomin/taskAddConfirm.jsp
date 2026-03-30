<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>タスク登録内容確認画面</title>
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

/* フォームカード風 */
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
    word-break: break-word;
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
    <h1>タスク登録</h1>
    <div class="user-info">
        <p>管理者：${employee.name}様ログイン中</p>
        <a href="/Task/logout" class="logout-link">ログアウト</a>
    </div>
</header>

<main>
    <div class="card-container">
        <h2>登録内容確認</h2>
        <p>下記の内容がよろしければ、登録ボタンを押してください</p>

        <form action="/Task/taskAddConfirm" method="post">
            <table>
                <tr>
                    <th>プロジェクトID</th>
                    <td><input type="hidden" name="projectId" value="${task.projectId}">${task.projectId}</td>
                </tr>
                <tr>
                    <th>社員番号</th>
                    <td><input type="hidden" name="employeeId" value="${task.employeeId}">${task.employeeId}</td>
                </tr>
                <tr>
                    <th>タスク内容</th>
                    <td><input type="hidden" name="taskDetail" value="${task.taskDetail}">${task.taskDetail}</td>
                </tr>
                <tr>
                    <th>期日</th>
                    <td><input type="hidden" name="taskLimit" value="${task.taskLimit}">${task.taskLimit}</td>
                </tr>
                <tr>
                    <th>優先度</th>
                    <td><input type="hidden" name="taskImportance" value="${task.taskImportance}">${task.taskImportance}</td>
                </tr>
            </table>
            <input type="submit" value="登録">
        </form>

        <div class="back-link">
            <a href="/Task/taskAdd">入力画面に戻る</a>
        </div>
    </div>
</main>

</body>
</html>
