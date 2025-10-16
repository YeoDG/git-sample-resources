<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <title>개인뱅킹 - ICC Bank</title>

    <!-- CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/common.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/layout.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/theme.css">

    <!-- JavaScript -->
    <script src="${pageContext.request.contextPath}/js/common.js"></script>
    <script src="${pageContext.request.contextPath}/js/validation.js"></script>
</head>
<body>
    <header class="main-header">
        <div class="header-container">
            <div class="logo">
                <a href="${pageContext.request.contextPath}/">
                    <img src="${pageContext.request.contextPath}/images/logo.png" alt="ICC Bank">
                </a>
            </div>
            <nav class="main-nav">
                <ul>
                    <li><a href="${pageContext.request.contextPath}/account/list">계좌조회</a></li>
                    <li><a href="${pageContext.request.contextPath}/transfer/form">이체</a></li>
                    <li><a href="${pageContext.request.contextPath}/loan/list">대출</a></li>
                    <li><a href="${pageContext.request.contextPath}/card/list">카드</a></li>
                </ul>
            </nav>
            <div class="user-info">
                <span class="user-name">${sessionScope.userName}님</span>
                <a href="${pageContext.request.contextPath}/logout" class="btn-logout">로그아웃</a>
            </div>
        </div>
    </header>
