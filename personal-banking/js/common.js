/**
 * ICC Bank - Common JavaScript
 * 공통 스크립트
 */

(function() {
    'use strict';

    // 전역 ICC 네임스페이스
    window.ICC = window.ICC || {};

    /**
     * 공통 유틸리티 함수
     */
    ICC.utils = {
        /**
         * 숫자 포맷팅 (3자리 콤마)
         * @param {number} num - 숫자
         * @returns {string} 포맷된 문자열
         */
        formatNumber: function(num) {
            if (num === null || num === undefined) return '0';
            return num.toString().replace(/\B(?=(\d{3})+(?!\d))/g, ',');
        },

        /**
         * 금액 포맷팅
         * @param {number} amount - 금액
         * @returns {string} 포맷된 금액 문자열
         */
        formatCurrency: function(amount) {
            return this.formatNumber(amount) + '원';
        },

        /**
         * 날짜 포맷팅
         * @param {Date} date - 날짜 객체
         * @param {string} format - 포맷 (default: 'YYYY-MM-DD')
         * @returns {string} 포맷된 날짜 문자열
         */
        formatDate: function(date, format) {
            if (!(date instanceof Date)) {
                date = new Date(date);
            }
            format = format || 'YYYY-MM-DD';

            var year = date.getFullYear();
            var month = ('0' + (date.getMonth() + 1)).slice(-2);
            var day = ('0' + date.getDate()).slice(-2);
            var hours = ('0' + date.getHours()).slice(-2);
            var minutes = ('0' + date.getMinutes()).slice(-2);
            var seconds = ('0' + date.getSeconds()).slice(-2);

            return format
                .replace('YYYY', year)
                .replace('MM', month)
                .replace('DD', day)
                .replace('HH', hours)
                .replace('mm', minutes)
                .replace('ss', seconds);
        },

        /**
         * 계좌번호 포맷팅
         * @param {string} accountNo - 계좌번호
         * @returns {string} 포맷된 계좌번호
         */
        formatAccountNo: function(accountNo) {
            if (!accountNo) return '';
            // 123-456789-01-001 형식
            return accountNo.replace(/(\d{3})(\d{6})(\d{2})(\d{3})/, '$1-$2-$3-$4');
        },

        /**
         * 전화번호 포맷팅
         * @param {string} phoneNo - 전화번호
         * @returns {string} 포맷된 전화번호
         */
        formatPhoneNo: function(phoneNo) {
            if (!phoneNo) return '';
            phoneNo = phoneNo.replace(/[^0-9]/g, '');

            if (phoneNo.length === 11) {
                return phoneNo.replace(/(\d{3})(\d{4})(\d{4})/, '$1-$2-$3');
            } else if (phoneNo.length === 10) {
                return phoneNo.replace(/(\d{3})(\d{3})(\d{4})/, '$1-$2-$3');
            }
            return phoneNo;
        },

        /**
         * 로컬 스토리지 저장
         * @param {string} key - 키
         * @param {*} value - 값
         */
        setStorage: function(key, value) {
            try {
                localStorage.setItem(key, JSON.stringify(value));
            } catch (e) {
                console.error('localStorage 저장 실패:', e);
            }
        },

        /**
         * 로컬 스토리지 조회
         * @param {string} key - 키
         * @returns {*} 저장된 값
         */
        getStorage: function(key) {
            try {
                var item = localStorage.getItem(key);
                return item ? JSON.parse(item) : null;
            } catch (e) {
                console.error('localStorage 조회 실패:', e);
                return null;
            }
        },

        /**
         * 로컬 스토리지 삭제
         * @param {string} key - 키
         */
        removeStorage: function(key) {
            try {
                localStorage.removeItem(key);
            } catch (e) {
                console.error('localStorage 삭제 실패:', e);
            }
        },

        /**
         * 쿠키 설정
         * @param {string} name - 쿠키명
         * @param {string} value - 값
         * @param {number} days - 유효기간(일)
         */
        setCookie: function(name, value, days) {
            var expires = '';
            if (days) {
                var date = new Date();
                date.setTime(date.getTime() + (days * 24 * 60 * 60 * 1000));
                expires = '; expires=' + date.toUTCString();
            }
            document.cookie = name + '=' + (value || '') + expires + '; path=/';
        },

        /**
         * 쿠키 조회
         * @param {string} name - 쿠키명
         * @returns {string} 쿠키 값
         */
        getCookie: function(name) {
            var nameEQ = name + '=';
            var ca = document.cookie.split(';');
            for (var i = 0; i < ca.length; i++) {
                var c = ca[i];
                while (c.charAt(0) === ' ') c = c.substring(1, c.length);
                if (c.indexOf(nameEQ) === 0) return c.substring(nameEQ.length, c.length);
            }
            return null;
        },

        /**
         * 쿠키 삭제
         * @param {string} name - 쿠키명
         */
        eraseCookie: function(name) {
            document.cookie = name + '=; Max-Age=-99999999;';
        },

        /**
         * URL 파라미터 조회
         * @param {string} name - 파라미터명
         * @returns {string} 파라미터 값
         */
        getUrlParameter: function(name) {
            name = name.replace(/[\[]/, '\\[').replace(/[\]]/, '\\]');
            var regex = new RegExp('[\\?&]' + name + '=([^&#]*)');
            var results = regex.exec(location.search);
            return results === null ? '' : decodeURIComponent(results[1].replace(/\+/g, ' '));
        },

        /**
         * 문자열이 비어있는지 체크
         * @param {string} str - 문자열
         * @returns {boolean} 비어있으면 true
         */
        isEmpty: function(str) {
            return !str || str.trim().length === 0;
        },

        /**
         * 숫자만 입력 가능하도록 필터링
         * @param {string} value - 입력값
         * @returns {string} 숫자만 포함된 문자열
         */
        onlyNumber: function(value) {
            return value.replace(/[^0-9]/g, '');
        },

        /**
         * 디바운싱 함수
         * @param {Function} func - 실행할 함수
         * @param {number} wait - 대기 시간(ms)
         * @returns {Function} 디바운스된 함수
         */
        debounce: function(func, wait) {
            var timeout;
            return function() {
                var context = this;
                var args = arguments;
                clearTimeout(timeout);
                timeout = setTimeout(function() {
                    func.apply(context, args);
                }, wait);
            };
        },

        /**
         * 로딩 스피너 표시
         */
        showLoading: function() {
            var loadingHtml = '<div id="loadingSpinner" class="loading-overlay">' +
                '<div class="loading"></div>' +
                '</div>';
            if (!document.getElementById('loadingSpinner')) {
                document.body.insertAdjacentHTML('beforeend', loadingHtml);
            }
        },

        /**
         * 로딩 스피너 숨김
         */
        hideLoading: function() {
            var spinner = document.getElementById('loadingSpinner');
            if (spinner) {
                spinner.remove();
            }
        }
    };

    /**
     * Ajax 요청 래퍼
     */
    ICC.ajax = {
        /**
         * GET 요청
         * @param {string} url - 요청 URL
         * @param {Object} data - 요청 데이터
         * @param {Function} success - 성공 콜백
         * @param {Function} error - 에러 콜백
         */
        get: function(url, data, success, error) {
            this.request('GET', url, data, success, error);
        },

        /**
         * POST 요청
         * @param {string} url - 요청 URL
         * @param {Object} data - 요청 데이터
         * @param {Function} success - 성공 콜백
         * @param {Function} error - 에러 콜백
         */
        post: function(url, data, success, error) {
            this.request('POST', url, data, success, error);
        },

        /**
         * Ajax 요청
         * @param {string} method - HTTP 메소드
         * @param {string} url - 요청 URL
         * @param {Object} data - 요청 데이터
         * @param {Function} success - 성공 콜백
         * @param {Function} error - 에러 콜백
         */
        request: function(method, url, data, success, error) {
            if (window.jQuery) {
                // jQuery 사용
                $.ajax({
                    type: method,
                    url: url,
                    data: method === 'GET' ? data : JSON.stringify(data),
                    contentType: method === 'POST' ? 'application/json' : undefined,
                    success: success,
                    error: error || this.defaultErrorHandler
                });
            } else {
                // Vanilla JS 사용
                var xhr = new XMLHttpRequest();
                xhr.open(method, url, true);
                xhr.setRequestHeader('Content-Type', 'application/json');

                xhr.onload = function() {
                    if (xhr.status >= 200 && xhr.status < 300) {
                        var response = JSON.parse(xhr.responseText);
                        if (success) success(response);
                    } else {
                        if (error) error(xhr);
                        else ICC.ajax.defaultErrorHandler(xhr);
                    }
                };

                xhr.onerror = function() {
                    if (error) error(xhr);
                    else ICC.ajax.defaultErrorHandler(xhr);
                };

                xhr.send(method === 'POST' ? JSON.stringify(data) : null);
            }
        },

        /**
         * 기본 에러 핸들러
         * @param {Object} xhr - XMLHttpRequest 또는 jQuery XHR 객체
         */
        defaultErrorHandler: function(xhr) {
            console.error('Ajax 요청 실패:', xhr);
            alert('요청 처리 중 오류가 발생했습니다.');
        }
    };

    /**
     * 페이지 로드 시 초기화
     */
    document.addEventListener('DOMContentLoaded', function() {
        console.log('ICC Bank 공통 스크립트 로드 완료');
    });

})();
