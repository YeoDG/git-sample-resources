<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<div class="content-wrapper">
    <div class="page-header">
        <h1>즉시 이체</h1>
        <p class="page-description">다른 계좌로 즉시 이체하실 수 있습니다.</p>
    </div>

    <form id="transferForm" name="transferForm" method="post" action="${pageContext.request.contextPath}/transfer/confirm">
        <div class="form-section">
            <h2>출금 계좌 정보</h2>
            <div class="form-group">
                <label for="fromAccount">출금 계좌 <span class="required">*</span></label>
                <select id="fromAccount" name="fromAccount" class="form-control" required>
                    <option value="">계좌를 선택하세요</option>
                    <c:forEach var="account" items="${myAccounts}">
                        <option value="${account.accountNo}"
                                data-balance="${account.balance}"
                                ${param.fromAccount == account.accountNo ? 'selected' : ''}>
                            ${account.accountNo} - ${account.accountName}
                            (잔액: <fmt:formatNumber value="${account.balance}" pattern="#,##0"/>원)
                        </option>
                    </c:forEach>
                </select>
            </div>
            <div class="form-group">
                <label>출금가능금액</label>
                <div class="available-balance">
                    <span id="availableBalance">0</span>원
                </div>
            </div>
        </div>

        <div class="form-section">
            <h2>입금 계좌 정보</h2>
            <div class="form-group">
                <label for="bankCode">은행 <span class="required">*</span></label>
                <select id="bankCode" name="bankCode" class="form-control" required>
                    <option value="">은행을 선택하세요</option>
                    <option value="001">ICC은행</option>
                    <option value="002">KB국민은행</option>
                    <option value="003">신한은행</option>
                    <option value="004">우리은행</option>
                    <option value="005">하나은행</option>
                </select>
            </div>
            <div class="form-group">
                <label for="toAccount">입금 계좌번호 <span class="required">*</span></label>
                <input type="text" id="toAccount" name="toAccount" class="form-control"
                       placeholder="'-' 없이 숫자만 입력" maxlength="14" required>
                <button type="button" class="btn btn-sm btn-secondary" onclick="verifyAccount()">
                    계좌확인
                </button>
            </div>
            <div class="form-group" id="accountOwnerDiv" style="display:none;">
                <label>예금주명</label>
                <div class="account-owner">
                    <span id="accountOwner"></span>
                </div>
            </div>
        </div>

        <div class="form-section">
            <h2>이체 정보</h2>
            <div class="form-group">
                <label for="amount">이체금액 <span class="required">*</span></label>
                <input type="text" id="amount" name="amount" class="form-control"
                       placeholder="이체할 금액을 입력하세요" maxlength="15" required>
                <div class="quick-amount">
                    <button type="button" class="btn btn-sm btn-light" onclick="setAmount(10000)">1만</button>
                    <button type="button" class="btn btn-sm btn-light" onclick="setAmount(50000)">5만</button>
                    <button type="button" class="btn btn-sm btn-light" onclick="setAmount(100000)">10만</button>
                    <button type="button" class="btn btn-sm btn-light" onclick="setAmount(500000)">50만</button>
                    <button type="button" class="btn btn-sm btn-light" onclick="setAmount(1000000)">100만</button>
                    <button type="button" class="btn btn-sm btn-light" onclick="setAllAmount()">전액</button>
                </div>
            </div>
            <div class="form-group">
                <label for="memo">받는분 통장 메모</label>
                <input type="text" id="memo" name="memo" class="form-control"
                       placeholder="받는 분 통장에 표시될 내용" maxlength="20">
            </div>
        </div>

        <div class="form-section">
            <h2>보안 인증</h2>
            <div class="form-group">
                <label for="password">이체 비밀번호 <span class="required">*</span></label>
                <input type="password" id="password" name="password" class="form-control"
                       placeholder="이체 비밀번호 4자리" maxlength="4" required>
            </div>
            <div class="form-group">
                <label for="otp">OTP 번호</label>
                <input type="text" id="otp" name="otp" class="form-control"
                       placeholder="OTP 6자리" maxlength="6">
            </div>
        </div>

        <div class="action-buttons">
            <button type="button" class="btn btn-secondary" onclick="resetForm()">
                다시입력
            </button>
            <button type="submit" class="btn btn-primary">
                다음 (이체확인)
            </button>
        </div>
    </form>
</div>

<script>
// 이체 폼 스크립트
$(document).ready(function() {
    // 출금계좌 변경 시
    $('#fromAccount').change(function() {
        var balance = $(this).find(':selected').data('balance') || 0;
        $('#availableBalance').text(balance.toLocaleString());
    });

    // 금액 입력 시 숫자만
    $('#amount').on('input', function() {
        this.value = this.value.replace(/[^0-9]/g, '');
    });

    // 계좌번호 입력 시 숫자만
    $('#toAccount').on('input', function() {
        this.value = this.value.replace(/[^0-9]/g, '');
    });

    // 폼 제출 시 유효성 검사
    $('#transferForm').submit(function(e) {
        if (!validateForm()) {
            e.preventDefault();
            return false;
        }
    });
});

function validateForm() {
    if (!$('#fromAccount').val()) {
        alert('출금 계좌를 선택하세요.');
        return false;
    }
    if (!$('#bankCode').val()) {
        alert('입금 은행을 선택하세요.');
        return false;
    }
    if (!$('#toAccount').val()) {
        alert('입금 계좌번호를 입력하세요.');
        return false;
    }
    if (!$('#amount').val() || parseInt($('#amount').val()) <= 0) {
        alert('이체금액을 입력하세요.');
        return false;
    }
    if (!$('#password').val()) {
        alert('이체 비밀번호를 입력하세요.');
        return false;
    }
    return true;
}

function verifyAccount() {
    var bankCode = $('#bankCode').val();
    var toAccount = $('#toAccount').val();

    if (!bankCode || !toAccount) {
        alert('은행과 계좌번호를 입력하세요.');
        return;
    }

    // AJAX로 계좌 확인 (샘플)
    $.ajax({
        url: '${pageContext.request.contextPath}/transfer/verifyAccount',
        type: 'POST',
        data: { bankCode: bankCode, accountNo: toAccount },
        success: function(response) {
            if (response.success) {
                $('#accountOwner').text(response.accountOwner);
                $('#accountOwnerDiv').show();
            } else {
                alert('계좌 확인에 실패했습니다.');
            }
        }
    });
}

function setAmount(amount) {
    $('#amount').val(amount);
}

function setAllAmount() {
    var balance = $('#fromAccount').find(':selected').data('balance') || 0;
    $('#amount').val(balance);
}

function resetForm() {
    document.getElementById('transferForm').reset();
    $('#accountOwnerDiv').hide();
    $('#availableBalance').text('0');
}
</script>
