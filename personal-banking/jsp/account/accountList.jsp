<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<div class="content-wrapper">
    <div class="page-header">
        <h1>계좌 조회</h1>
        <p class="page-description">보유하신 계좌 목록을 확인하실 수 있습니다.</p>
    </div>

    <div class="account-summary">
        <div class="summary-item">
            <span class="label">총 보유 계좌</span>
            <span class="value">${accountCount}개</span>
        </div>
        <div class="summary-item">
            <span class="label">총 잔액</span>
            <span class="value"><fmt:formatNumber value="${totalBalance}" pattern="#,##0"/>원</span>
        </div>
    </div>

    <div class="account-list">
        <table class="data-table">
            <thead>
                <tr>
                    <th>계좌번호</th>
                    <th>계좌명</th>
                    <th>상품명</th>
                    <th>잔액</th>
                    <th>개설일</th>
                    <th>관리</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="account" items="${accountList}">
                    <tr>
                        <td>${account.accountNo}</td>
                        <td>${account.accountName}</td>
                        <td>${account.productName}</td>
                        <td class="text-right">
                            <fmt:formatNumber value="${account.balance}" pattern="#,##0"/>원
                        </td>
                        <td>${account.openDate}</td>
                        <td>
                            <a href="${pageContext.request.contextPath}/account/detail?accountNo=${account.accountNo}"
                               class="btn btn-sm btn-primary">상세보기</a>
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${empty accountList}">
                    <tr>
                        <td colspan="6" class="text-center">조회된 계좌가 없습니다.</td>
                    </tr>
                </c:if>
            </tbody>
        </table>
    </div>

    <div class="action-buttons">
        <button type="button" class="btn btn-secondary" onclick="location.href='${pageContext.request.contextPath}/account/open'">
            계좌 개설하기
        </button>
        <button type="button" class="btn btn-primary" onclick="location.reload()">
            새로고침
        </button>
    </div>
</div>

<script>
// 계좌 목록 페이지 스크립트
$(document).ready(function() {
    console.log('계좌 목록 페이지 로드 완료');
});
</script>
