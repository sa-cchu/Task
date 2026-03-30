<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // ルートURLにアクセスされた場合、自動的にログイン画面のコントローラーに転送する
    response.sendRedirect(request.getContextPath() + "/login");
%>
