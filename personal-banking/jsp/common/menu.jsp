<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<aside class="side-menu">
    <nav class="menu-nav">
        <ul class="menu-list">
            <li class="menu-item">
                <a href="#" class="menu-title">계좌</a>
                <ul class="sub-menu">
                    <li><a href="${pageContext.request.contextPath}/account/list">계좌조회</a></li>
                    <li><a href="${pageContext.request.contextPath}/account/detail">계좌상세</a></li>
                    <li><a href="${pageContext.request.contextPath}/account/history">거래내역</a></li>
                </ul>
            </li>
            <li class="menu-item">
                <a href="#" class="menu-title">이체</a>
                <ul class="sub-menu">
                    <li><a href="${pageContext.request.contextPath}/transfer/form">즉시이체</a></li>
                    <li><a href="${pageContext.request.contextPath}/transfer/reserve">예약이체</a></li>
                    <li><a href="${pageContext.request.contextPath}/transfer/history">이체내역</a></li>
                </ul>
            </li>
            <li class="menu-item">
                <a href="#" class="menu-title">대출</a>
                <ul class="sub-menu">
                    <li><a href="${pageContext.request.contextPath}/loan/list">대출조회</a></li>
                    <li><a href="${pageContext.request.contextPath}/loan/apply">대출신청</a></li>
                    <li><a href="${pageContext.request.contextPath}/loan/repay">상환하기</a></li>
                </ul>
            </li>
            <li class="menu-item">
                <a href="#" class="menu-title">카드</a>
                <ul class="sub-menu">
                    <li><a href="${pageContext.request.contextPath}/card/list">카드조회</a></li>
                    <li><a href="${pageContext.request.contextPath}/card/usage">이용내역</a></li>
                    <li><a href="${pageContext.request.contextPath}/card/payment">결제하기</a></li>
                </ul>
            </li>
        </ul>
    </nav>
</aside>
