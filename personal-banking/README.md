# ICC Bank - Personal Banking Resources

개인뱅킹 서비스를 위한 샘플 리소스 프로젝트입니다.

## 프로젝트 구조

```
personal-banking/
├── jsp/                  # JSP 파일
│   ├── account/         # 계좌 관련 페이지
│   │   ├── accountList.jsp       # 계좌 목록
│   │   └── accountDetail.jsp     # 계좌 상세
│   ├── transfer/        # 이체 관련 페이지
│   │   ├── transferForm.jsp      # 이체 입력
│   │   └── transferConfirm.jsp   # 이체 확인
│   └── common/          # 공통 JSP
│       ├── header.jsp            # 헤더
│       ├── footer.jsp            # 푸터
│       └── menu.jsp              # 사이드 메뉴
├── css/                 # 스타일시트
│   ├── common.css       # 공통 스타일
│   ├── layout.css       # 레이아웃 스타일
│   └── theme.css        # 테마 스타일
└── js/                  # JavaScript
    ├── common.js        # 공통 스크립트
    └── validation.js    # 검증 스크립트
```

## 파일 설명

### JSP 파일

#### Common (공통)
- **header.jsp**: 페이지 상단 헤더 (로고, 메인 메뉴, 사용자 정보)
- **footer.jsp**: 페이지 하단 푸터 (회사 정보, 링크, 저작권)
- **menu.jsp**: 좌측 사이드 메뉴 (계좌, 이체, 대출, 카드 메뉴)

#### Account (계좌)
- **accountList.jsp**: 보유 계좌 목록 조회
- **accountDetail.jsp**: 계좌 상세 정보 및 최근 거래내역

#### Transfer (이체)
- **transferForm.jsp**: 이체 정보 입력 폼
- **transferConfirm.jsp**: 이체 내용 확인 및 실행

### CSS 파일

- **common.css**: 기본 스타일, 버튼, 폼, 테이블 등 공통 컴포넌트
- **layout.css**: 헤더, 푸터, 사이드 메뉴 등 레이아웃 요소
- **theme.css**: 색상, 카드, 알림 등 테마 관련 스타일

### JavaScript 파일

- **common.js**: 공통 유틸리티 함수 (포맷팅, Ajax, 로컬스토리지 등)
- **validation.js**: 입력 검증 및 자동 포맷팅 함수

## 사용 방법

### 템플릿 구성 예시

```xml
<tiles:definition name="account/list" template="/jsp/common/layout.jsp">
    <tiles:putAttribute name="header" value="/jsp/common/header.jsp"/>
    <tiles:putAttribute name="menu" value="/jsp/common/menu.jsp"/>
    <tiles:putAttribute name="body" value="/jsp/account/accountList.jsp"/>
    <tiles:putAttribute name="footer" value="/jsp/common/footer.jsp"/>
</tiles:definition>
```

### JavaScript 사용 예시

```javascript
// 금액 포맷팅
var formatted = ICC.utils.formatCurrency(1000000);
// 결과: "1,000,000원"

// 계좌번호 검증
if (ICC.validator.isValidAccountNo('123456789012')) {
    // 유효한 계좌번호
}

// Ajax 요청
ICC.ajax.post('/api/transfer', {
    fromAccount: '123-456789-01-001',
    toAccount: '987-654321-01-001',
    amount: 100000
}, function(response) {
    console.log('이체 성공:', response);
});
```

## 주요 기능

### 1. 계좌 조회
- 보유 계좌 목록 표시
- 계좌별 잔액 확인
- 계좌 상세 정보 및 거래내역

### 2. 이체
- 출금 계좌 선택
- 입금 은행/계좌 입력
- 이체 금액 입력 (빠른 금액 선택 버튼)
- 계좌 확인 (예금주 조회)
- 보안 인증 (비밀번호, OTP)

### 3. 입력 검증
- 계좌번호 형식 검증
- 금액 범위 검증
- 비밀번호 형식 검증
- 실시간 입력 검증

### 4. 자동 포맷팅
- 계좌번호 자동 하이픈 삽입
- 금액 천단위 콤마 표시
- 전화번호 자동 포맷팅

## 기술 스택

- **JSP/JSTL**: 서버 사이드 렌더링
- **jQuery**: JavaScript 라이브러리 (선택사항)
- **CSS3**: 스타일링
- **Vanilla JavaScript**: 순수 자바스크립트 지원

## 브라우저 지원

- Chrome (최신 버전)
- Firefox (최신 버전)
- Safari (최신 버전)
- Edge (최신 버전)
- IE 11+ (제한적 지원)

## 라이선스

ICC Bank Internal Use Only

## 작성 정보

- **작성자**: ICC Development Team
- **작성일**: 2025-10-01
- **버전**: 1.0.0
