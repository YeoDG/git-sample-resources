/**
 * ICC Bank - Validation JavaScript
 * 입력 검증 스크립트
 */

(function() {
    'use strict';

    window.ICC = window.ICC || {};

    /**
     * 입력 검증 유틸리티
     */
    ICC.validator = {
        /**
         * 계좌번호 검증
         * @param {string} accountNo - 계좌번호
         * @returns {boolean} 유효성 여부
         */
        isValidAccountNo: function(accountNo) {
            if (!accountNo) return false;
            // 숫자만, 12-14자리
            var cleaned = accountNo.replace(/[^0-9]/g, '');
            return cleaned.length >= 12 && cleaned.length <= 14;
        },

        /**
         * 이체 비밀번호 검증
         * @param {string} password - 비밀번호
         * @returns {boolean} 유효성 여부
         */
        isValidTransferPassword: function(password) {
            if (!password) return false;
            // 4자리 숫자
            return /^\d{4}$/.test(password);
        },

        /**
         * OTP 검증
         * @param {string} otp - OTP 번호
         * @returns {boolean} 유효성 여부
         */
        isValidOTP: function(otp) {
            if (!otp) return true; // OTP는 선택사항
            // 6자리 숫자
            return /^\d{6}$/.test(otp);
        },

        /**
         * 금액 검증
         * @param {string|number} amount - 금액
         * @param {number} min - 최소금액 (optional)
         * @param {number} max - 최대금액 (optional)
         * @returns {boolean} 유효성 여부
         */
        isValidAmount: function(amount, min, max) {
            var numAmount = parseInt(String(amount).replace(/[^0-9]/g, ''));

            if (isNaN(numAmount) || numAmount <= 0) return false;
            if (min && numAmount < min) return false;
            if (max && numAmount > max) return false;

            return true;
        },

        /**
         * 이메일 검증
         * @param {string} email - 이메일
         * @returns {boolean} 유효성 여부
         */
        isValidEmail: function(email) {
            if (!email) return false;
            var emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            return emailRegex.test(email);
        },

        /**
         * 전화번호 검증
         * @param {string} phoneNo - 전화번호
         * @returns {boolean} 유효성 여부
         */
        isValidPhoneNo: function(phoneNo) {
            if (!phoneNo) return false;
            var cleaned = phoneNo.replace(/[^0-9]/g, '');
            // 10-11자리
            return cleaned.length === 10 || cleaned.length === 11;
        },

        /**
         * 주민등록번호 검증
         * @param {string} residentNo - 주민등록번호
         * @returns {boolean} 유효성 여부
         */
        isValidResidentNo: function(residentNo) {
            if (!residentNo) return false;
            var cleaned = residentNo.replace(/[^0-9]/g, '');

            if (cleaned.length !== 13) return false;

            // 체크섬 검증
            var weights = [2, 3, 4, 5, 6, 7, 8, 9, 2, 3, 4, 5];
            var sum = 0;

            for (var i = 0; i < 12; i++) {
                sum += parseInt(cleaned.charAt(i)) * weights[i];
            }

            var checkDigit = (11 - (sum % 11)) % 10;
            return checkDigit === parseInt(cleaned.charAt(12));
        },

        /**
         * 사업자등록번호 검증
         * @param {string} businessNo - 사업자등록번호
         * @returns {boolean} 유효성 여부
         */
        isValidBusinessNo: function(businessNo) {
            if (!businessNo) return false;
            var cleaned = businessNo.replace(/[^0-9]/g, '');

            if (cleaned.length !== 10) return false;

            // 체크섬 검증
            var weights = [1, 3, 7, 1, 3, 7, 1, 3, 5];
            var sum = 0;

            for (var i = 0; i < 9; i++) {
                sum += parseInt(cleaned.charAt(i)) * weights[i];
            }

            sum += Math.floor((parseInt(cleaned.charAt(8)) * 5) / 10);
            var checkDigit = (10 - (sum % 10)) % 10;

            return checkDigit === parseInt(cleaned.charAt(9));
        },

        /**
         * 비밀번호 강도 검증
         * @param {string} password - 비밀번호
         * @returns {Object} {valid: boolean, strength: string, message: string}
         */
        checkPasswordStrength: function(password) {
            if (!password) {
                return { valid: false, strength: 'none', message: '비밀번호를 입력하세요.' };
            }

            var result = { valid: false, strength: 'weak', message: '' };

            // 길이 체크
            if (password.length < 8) {
                result.message = '비밀번호는 최소 8자 이상이어야 합니다.';
                return result;
            }

            // 패턴 체크
            var hasUpper = /[A-Z]/.test(password);
            var hasLower = /[a-z]/.test(password);
            var hasNumber = /[0-9]/.test(password);
            var hasSpecial = /[!@#$%^&*(),.?":{}|<>]/.test(password);

            var patternCount = [hasUpper, hasLower, hasNumber, hasSpecial].filter(Boolean).length;

            if (patternCount < 2) {
                result.message = '영문, 숫자, 특수문자 중 2가지 이상 조합해주세요.';
                return result;
            }

            result.valid = true;

            if (patternCount === 2) {
                result.strength = 'medium';
                result.message = '보통 수준의 비밀번호입니다.';
            } else if (patternCount === 3) {
                result.strength = 'strong';
                result.message = '강력한 비밀번호입니다.';
            } else {
                result.strength = 'very-strong';
                result.message = '매우 강력한 비밀번호입니다.';
            }

            return result;
        },

        /**
         * 폼 필드 검증
         * @param {HTMLFormElement} form - 폼 엘리먼트
         * @returns {Object} {valid: boolean, errors: Array}
         */
        validateForm: function(form) {
            var errors = [];
            var inputs = form.querySelectorAll('input[required], select[required], textarea[required]');

            inputs.forEach(function(input) {
                if (!input.value || input.value.trim() === '') {
                    var label = form.querySelector('label[for="' + input.id + '"]');
                    var fieldName = label ? label.textContent : input.name;
                    errors.push(fieldName + '을(를) 입력하세요.');
                }
            });

            return {
                valid: errors.length === 0,
                errors: errors
            };
        },

        /**
         * 입력 필드에 실시간 검증 적용
         * @param {string} inputId - 입력 필드 ID
         * @param {Function} validationFunc - 검증 함수
         * @param {string} errorMessage - 에러 메시지
         */
        applyRealTimeValidation: function(inputId, validationFunc, errorMessage) {
            var input = document.getElementById(inputId);
            if (!input) return;

            var errorDiv = document.createElement('div');
            errorDiv.className = 'validation-error';
            errorDiv.style.color = '#dc3545';
            errorDiv.style.fontSize = '12px';
            errorDiv.style.marginTop = '5px';
            errorDiv.style.display = 'none';
            errorDiv.textContent = errorMessage;

            input.parentNode.appendChild(errorDiv);

            input.addEventListener('blur', function() {
                if (!validationFunc(input.value)) {
                    input.style.borderColor = '#dc3545';
                    errorDiv.style.display = 'block';
                } else {
                    input.style.borderColor = '#28a745';
                    errorDiv.style.display = 'none';
                }
            });

            input.addEventListener('input', function() {
                if (validationFunc(input.value)) {
                    input.style.borderColor = '#28a745';
                    errorDiv.style.display = 'none';
                }
            });
        }
    };

    /**
     * 자동 포맷팅 유틸리티
     */
    ICC.formatter = {
        /**
         * 계좌번호 자동 포맷팅 적용
         * @param {string} inputId - 입력 필드 ID
         */
        applyAccountNoFormat: function(inputId) {
            var input = document.getElementById(inputId);
            if (!input) return;

            input.addEventListener('input', function(e) {
                var value = e.target.value.replace(/[^0-9]/g, '');
                var formatted = '';

                if (value.length > 0) {
                    formatted = value.substring(0, 3);
                }
                if (value.length >= 4) {
                    formatted += '-' + value.substring(3, 9);
                }
                if (value.length >= 10) {
                    formatted += '-' + value.substring(9, 11);
                }
                if (value.length >= 12) {
                    formatted += '-' + value.substring(11, 14);
                }

                e.target.value = formatted;
            });
        },

        /**
         * 금액 자동 포맷팅 적용
         * @param {string} inputId - 입력 필드 ID
         */
        applyAmountFormat: function(inputId) {
            var input = document.getElementById(inputId);
            if (!input) return;

            input.addEventListener('input', function(e) {
                var value = e.target.value.replace(/[^0-9]/g, '');
                e.target.value = ICC.utils.formatNumber(value);
            });

            input.addEventListener('blur', function(e) {
                var value = e.target.value.replace(/[^0-9]/g, '');
                if (value) {
                    e.target.value = ICC.utils.formatNumber(value) + '원';
                }
            });

            input.addEventListener('focus', function(e) {
                var value = e.target.value.replace(/[^0-9]/g, '');
                e.target.value = value;
            });
        },

        /**
         * 전화번호 자동 포맷팅 적용
         * @param {string} inputId - 입력 필드 ID
         */
        applyPhoneNoFormat: function(inputId) {
            var input = document.getElementById(inputId);
            if (!input) return;

            input.addEventListener('input', function(e) {
                var value = e.target.value.replace(/[^0-9]/g, '');
                e.target.value = ICC.utils.formatPhoneNo(value);
            });
        }
    };

    // 페이지 로드 시 초기화
    document.addEventListener('DOMContentLoaded', function() {
        console.log('ICC Bank 검증 스크립트 로드 완료');
    });

})();
