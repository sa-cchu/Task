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

/* フォームカード風 */
.card-container {
    max-width: 700px;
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

        <c:if test="${editError != null}">
            <div class="error-single">
                <p>${editError}</p>
            </div>
        </c:if>

        <h2>タスク編集フォーム</h2>
        <p>下記のフォームより、必要項目を入力して編集してください</p>

        <form action="/Task/userTaskEdit" method="post"onsubmit="return confirm('本当に編集しますか？');">
            <table>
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
                            <input type="radio" id="task1" name="taskProgress" value="未着手" required>
                            <label for="task1">未着手</label>
                            <input type="radio" id="task2" name="taskProgress" value="作業中">
                            <label for="task2">作業中</label>
                            <input type="radio" id="task3" name="taskProgress" value="完了">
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
            <input type="hidden" name="taskId" value="${taskId}">
            <input type="submit" value="編集する">
        </form>

        <div class="back-link">
            <a href="/Task/userTaskEditSelect?employeeId=${employee.employeeId}">選択画面に戻る</a>
        </div>
    </div>
</main>

</body>
</html>
