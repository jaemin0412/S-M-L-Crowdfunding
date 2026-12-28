# S-M-L Crowdfunding Platform (Portfolio Summary)

와디즈 스타일의 크라우드펀딩 웹 플랫폼 **S-M-L** 프로젝트의 포트폴리오용 공개 저장소입니다.  
팀 협업 규칙 및 보안 유지를 위해 전체 소스코드는 Private 저장소로 관리하며, 본 저장소에는 DB 스키마와 프로젝트 설계·구현 요약 문서를 정리했습니다.

## 팀 구성 및 역할
- **팀원**: 신민수(팀장), 김민호, 박래원, 김재민
- **본인(김재민) 담당 영역**: 백엔드·DB 설계 및 핵심 기능 연동(주문/결제 흐름, 관리자·오토파일럿 관제 및 감사 로그 구조 정리)

## 기술 스택
- **Backend**: Java, JSP/Servlet (FrontController, Action, DAO/DTO, DBManager)
- **Database**: MySQL (`wadiz_db`)
- **Integrations**: PortOne V2 결제, Gmail SMTP 알림, 로컬 Ollama(`qwen3:8`) 기반 AI 추천/TTS 및 오토파일럿

## 주요 기능
- 펀딩 프로젝트 탐색·검색·랭킹·상세·댓글 및 찜/장바구니
- 주문서 작성, 결제 draft/스케줄러 처리, 배송 추적
- 메이커 프로젝트 등록·관리·환불 및 정산 내역/CSV 내보내기
- 관리자 대시보드, 무인 오토파일럿 스케줄러, 감사 로그(`wadiz_admin_audit_log`)

## 데이터베이스 구조
- 스키마 파일: `database/wadiz_db_schema.sql` (`Dump Structure Only` 기준 추출)
- 핵심 테이블 예시: `wadiz_admin_audit_log`, `wadiz_admin_auto_config`, `wadiz_orders`, `wadiz_product`

## 보안 및 운영 메모
- API 키, 시크릿, DB 접속 정보 및 실사용자 데이터는 저장소에 포함하지 않았습니다.