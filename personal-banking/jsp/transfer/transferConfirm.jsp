<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<div class="content-wrapper">
    <div class="page-header">
        <h1>이체 확인</h1>
        <p class="page-description">아래 내용을 확인하시고 이체를 진행해주세요.</p>
    </div>

    <div class="transfer-confirm-info">
        <div class="confirm-section">
            <h2>이체 정보 확인</h2>
            <table class="info-table">
                <colgroup>
                    <col width="30%">
                    <col width="70%">
                </colgroup>
                <tbody>
                    <tr>
                        <th>출금 계좌</th>
                        <td>${transfer.fromAccountNo} (${transfer.fromAccountName})</td>
                    </tr>
                    <tr>
                        <th>출금가능금액</th>
                        <td><fmt:formatNumber value="${transfer.availableBalance}" pattern="#,##0"/>원</td>
                    </tr>
                    <tr>
                        <th>입금 은행</th>
                        <td>${transfer.bankName}</td>
                    </tr>
                    <tr>
                        <th>입금 계좌</th>
                        <td>${transfer.toAccountNo}</td>
                    </tr>
                    <tr>
                        <th>예금주명</th>
                        <td>${transfer.accountOwner}</td>
                    </tr>
                    <tr>
                        <th>이체 금액</th>
                        <td class="amount-highlight">
                            <fmt:formatNumber value="${transfer.amount}" pattern="#,##0"/>원
                        </td>
                    </tr>
                    <tr>
                        <th>수수료</th>
                        <td><fmt:formatNumber value="${transfer.fee}" pattern="#,##0"/>원</td>
                    </tr>
                    <tr>
                        <th>총 출금액</th>
                        <td class="amount-highlight">
                            <fmt:formatNumber value="${transfer.totalAmount}" pattern="#,##0"/>원
                        </td>
                    </tr>
                    <c:if test="${not empty transfer.memo}">
                        <tr>
                            <th>받는분 메모</th>
                            <td>${transfer.memo}</td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>

        <div class="notice-box">
            <h3>유의사항</h3>
            <ul>
                <li>이체 후에는 취소가 불가능합니다.</li>
                <li>입금계좌와 예금주명을 다시 한 번 확인해주세요.</li>
                <li>이체 금액과 수수료를 포함한 총 출금액을 확인해주세요.</li>
                <li>보이스피싱 등 금융사기에 유의하시기 바랍니다.</li>
            </ul>
        </div>
    </div>

    <form id="confirmForm" method="post" action="${pageContext.request.contextPath}/transfer/process">
        <input type="hidden" name="fromAccount" value="${transfer.fromAccountNo}">
        <input type="hidden" name="bankCode" value="${transfer.bankCode}">
        <input type="hidden" name="toAccount" value="${transfer.toAccountNo}">
        <input type="hidden" name="amount" value="${transfer.amount}">
        <input type="hidden" name="memo" value="${transfer.memo}">
        <input type="hidden" name="password" value="${transfer.password}">
        <input type="hidden" name="otp" value="${transfer.otp}">

        <div class="action-buttons">
            <button type="button" class="btn btn-secondary" onclick="history.back()">
                이전으로
            </button>
            <button type="submit" class="btn btn-primary btn-lg">
                이체 실행
            </button>
        </div>
    </form>
</div>

<script>
$(document).ready(function() {
    $('#confirmForm').submit(function(e) {
        if (!confirm('정말로 이체하시겠습니까?')) {
            e.preventDefault();
            return false;
        }
    });
});
</script>

<style>
.amount-highlight {
    font-size: 1.2em;
    font-weight: bold;
    color: #e74c3c;
}

.notice-box {
    margin-top: 30px;
    padding: 20px;
    background-color: #fff3cd;
    border: 1px solid #ffc107;
    border-radius: 4px;
}

.notice-box h3 {
    margin-top: 0;
    color: #856404;
}

.notice-box ul {
    margin-bottom: 0;
    padding-left: 20px;
}

.notice-box li {
    margin: 5px 0;
    color: #856404;
}
</style>
