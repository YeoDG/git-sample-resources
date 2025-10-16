<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<div class="content-wrapper">
    <div class="page-header">
        <h1>계좌 상세 정보</h1>
        <p class="page-description">계좌의 상세 정보와 최근 거래내역을 확인할 수 있습니다.</p>
    </div>

    <div class="account-detail-info">
        <div class="info-section">
            <h2>계좌 정보</h2>
            <table class="info-table">
                <colgroup>
                    <col width="30%">
                    <col width="70%">
                </colgroup>
                <tbody>
                    <tr>
                        <th>계좌번호</th>
                        <td>${account.accountNo}</td>
                    </tr>
                    <tr>
                        <th>계좌명</th>
                        <td>${account.accountName}</td>
                    </tr>
                    <tr>
                        <th>상품명</th>
                        <td>${account.productName}</td>
                    </tr>
                    <tr>
                        <th>현재 잔액</th>
                        <td class="amount">
                            <fmt:formatNumber value="${account.balance}" pattern="#,##0"/>원
                        </td>
                    </tr>
                    <tr>
                        <th>이용가능 금액</th>
                        <td class="amount">
                            <fmt:formatNumber value="${account.availableBalance}" pattern="#,##0"/>원
                        </td>
                    </tr>
                    <tr>
                        <th>개설일</th>
                        <td>${account.openDate}</td>
                    </tr>
                    <tr>
                        <th>계좌상태</th>
                        <td>
                            <span class="badge badge-${account.status == '정상' ? 'success' : 'danger'}">
                                ${account.status}
                            </span>
                        </td>
                    </tr>
                </tbody>
            </table>
        </div>

        <div class="recent-transactions">
            <h2>최근 거래내역 (최근 10건)</h2>
            <table class="data-table">
                <thead>
                    <tr>
                        <th>거래일시</th>
                        <th>거래유형</th>
                        <th>거래내용</th>
                        <th>출금</th>
                        <th>입금</th>
                        <th>잔액</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="tx" items="${recentTransactions}">
                        <tr>
                            <td>${tx.txDateTime}</td>
                            <td>${tx.txType}</td>
                            <td>${tx.txDesc}</td>
                            <td class="text-right text-danger">
                                <c:if test="${tx.withdrawAmt > 0}">
                                    <fmt:formatNumber value="${tx.withdrawAmt}" pattern="#,##0"/>
                                </c:if>
                            </td>
                            <td class="text-right text-success">
                                <c:if test="${tx.depositAmt > 0}">
                                    <fmt:formatNumber value="${tx.depositAmt}" pattern="#,##0"/>
                                </c:if>
                            </td>
                            <td class="text-right">
                                <fmt:formatNumber value="${tx.balance}" pattern="#,##0"/>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty recentTransactions}">
                        <tr>
                            <td colspan="6" class="text-center">최근 거래내역이 없습니다.</td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>

    <div class="action-buttons">
        <button type="button" class="btn btn-secondary" onclick="history.back()">
            목록으로
        </button>
        <button type="button" class="btn btn-primary" onclick="location.href='${pageContext.request.contextPath}/transfer/form?fromAccount=${account.accountNo}'">
            이체하기
        </button>
        <button type="button" class="btn btn-info" onclick="printAccount()">
            거래내역 인쇄
        </button>
    </div>
</div>

<script>
function printAccount() {
    window.print();
}
</script>
