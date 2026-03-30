<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>登録完了画面</title>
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
    margin-bottom: 25px;
}

/* 中央のリンクをカード風に */
div.card {
    background-color: #fff3e0;
    max-width: 300px;
    margin: 0 auto;
    padding: 25px 20px;
    border-radius: 12px;
    box-shadow: 0 6px 18px rgba(0,0,0,0.12);
    text-align: center;
}

div.card a {
    display: inline-block;
    margin-top: 15px;
    padding: 10px 20px;
    background: linear-gradient(135deg, #ff8f00, #ff6f00);
    color: #fff;
    font-weight: bold;
    text-decoration: none;
    border-radius: 8px;
    transition: all 0.3s;
}

div.card a:hover {
    background: linear-gradient(135deg, #ff6f00, #ff8f00);
    transform: translateY(-2px);
    box-shadow: 0 6px 12px rgba(0,0,0,0.2);
}
</style>
</head>
<body>

<h1>ユーザー登録完了</h1>
<h2>ユーザー登録が完了しました</h2>

<div class="card">
    <a href="/Task/login">ログイン画面に戻る</a>
</div>

</body>
</html>
