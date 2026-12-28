# S-M-L Crowdfunding Platform (Portfolio Summary)

와디즈 스타일의 크라우드펀딩 웹 플랫폼 **S-M-L** 프로젝트의 포트폴리오용 공개 저장소입니다.  
팀 협업 규칙 및 보안 유지를 위해 전체 소스코드는 Private 저장소(`New_Wadiz_Github`)로 관리하며, 본 저장소에는 DB 스키마와 프로젝트 설계·구현 요약 문서, 개발 로그를 정리했습니다[cite: 5, 6, 7, 9].

## 팀 구성 및 역할
- **팀원**: 신민수(팀장), 김민호, 박래원, 김재민
- **본인(김재민) 담당 영역**: 백엔드·DB 설계 및 핵심 기능 연동(주문/결제 흐름, 관리자·오토파일럿 관제 및 감사 로그 구조 정리)

## 기술 스택
- **Backend**: Java, JSP/Servlet (FrontController, Action, DAO/DTO, DBManager)[cite: 5]
- **Database**: MySQL (`wadiz_db`)[cite: 5, 6]
- **Integrations**: PortOne V2 결제, Gmail SMTP 알림, 로컬 Ollama(`qwen3:8`) 기반 AI 추천/TTS 및 오토파일럿[cite: 5, 6]

## 주요 기능
- 펀딩 프로젝트 탐색·검색·랭킹·상세·댓글 및 찜/장바구니[cite: 5, 6]
- 주문서 작성, 결제 draft/스케줄러 처리, 배송 추적[cite: 5, 6]
- 메이커 프로젝트 등록·관리·환불 및 정산 내역/CSV 내보내기[cite: 5]
- 관리자 대시보드, 무인 오토파일럿 스케줄러, 감사 로그(`wadiz_admin_audit_log`)[cite: 5, 6]

## 개발 로그 (Development Log)
> 원본 저장소(`New_Wadiz_Github`, 누적 **233 Commits**)의 작업 흐름을 포트폴리오 열람용으로 요약했습니다[cite: 7, 9]. 상세 커밋 히스토리와 전체 소스코드는 팀원 합의 및 보안 정책에 따라 Private 저장소에서 보관합니다[cite: 7, 9].

| 구분 / 시기 | 주요 작업 내용 | 관련 모듈·테이블 |
| :--- | :--- | :--- |
| **기반 구조 & 프론트엔드 정리** | JSP 인라인 스타일·스크립트 외부화 리팩토링, `wadiz_main.jsp`의 `NoClassDefFoundError` 해결, FrontController/Action/DAO/DTO 구조 정비 | `WadizFrontController`, `DBManager`, `css/`, `js/`[cite: 5] |
| **회원·보안·결제·알림** | 비밀번호 해싱 및 재설정 로직 정비, PortOne 결제 연동·스케줄러(`FundingService`, `FundingScheduler`), 메일 발송 모듈 구축 | `PasswordUtil`, `PasswordMigration`, `PortOne`, `MailService`[cite: 5] |
| **AI·챗봇·오토파일럿** | 로컬 LLM 연동 AI 추천/TTS 서블릿 및 무인 오토파일럿 스케줄러·배치 심사 흐름 구축 | `AiRecommendServlet`, `AiTtsServlet`, `AutoPilotScheduler`, `AdminAutoPilotDAO`[cite: 5, 6] |
| **운영·감사 로그 검증** | 1:1 문의 답변, 프로젝트 승인·수정 권한 제어, 자동 스케줄러 실행 이력 축적 (`wadiz_admin_audit_log` 기준 5,000건 이상 로그 검증) | `wadiz_admin_audit_log`, `wadiz_admin_auto_config`, `WadizAdminAction`[cite: 5, 6] |

## 데이터베이스 구조
- 스키마 파일: `database/wadiz_db_schema.sql` (`Dump Structure Only` 기준 추출)[cite: 6, 9]
- 핵심 테이블 예시: `wadiz_admin_audit_log`, `wadiz_admin_auto_config`, `wadiz_orders`, `wadiz_product`[cite: 5, 6]

## 보안 및 운영 메모
- API 키, 시크릿, DB 접속 정보 및 실사용자 데이터는 저장소에 포함하지 않았습니다[cite: 5, 6].
