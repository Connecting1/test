# Pludy Backend

파인만 학습법 기반 학습 플랫폼 백엔드 서버

## 프로젝트 구조

```
backend/
├── app/
│   ├── api/                    # API 엔드포인트
│   │   ├── main.py            # FastAPI 앱 메인 파일 (모든 라우트 포함)
│   │   └── routes/            # 라우트 모듈 (향후 분리 가능)
│   │
│   ├── core/                   # 핵심 설정 및 인증
│   │   ├── database.py        # 데이터베이스 연결 설정
│   │   └── auth.py            # JWT 인증 및 비밀번호 해싱
│   │
│   ├── models/                 # 데이터베이스 모델
│   │   ├── models.py          # SQLAlchemy ORM 모델 정의
│   │   └── __init__.py
│   │
│   ├── services/               # 비즈니스 로직
│   │   ├── rag_system.py      # RAG (Retrieval-Augmented Generation) 시스템
│   │   ├── feynman_prompts.py # 파인만 학습법 프롬프트 엔진
│   │   ├── learning_flow.py   # 학습 흐름 관리
│   │   ├── evaluation_system.py # 학습 평가 시스템
│   │   └── quiz_generator.py  # AI 퀴즈 생성기
│   │
│   └── utils/                  # 유틸리티 함수
│       └── pdf_utils.py        # PDF 텍스트 추출 및 처리
│
├── migrations/                 # 데이터베이스 마이그레이션 스크립트
│   ├── migrate_add_original_question.py
│   ├── migrate_add_planner_tables.py
│   ├── migrate_add_quiz_tables.py
│   ├── migrate_add_quiz_image.py
│   └── migrate_fix_schedule_color.py
│
├── uploads/                    # 사용자 업로드 파일 저장소
├── requirements.txt            # Python 패키지 의존성
├── run.py                      # 서버 실행 스크립트
└── reset_db.py                # 데이터베이스 리셋 스크립트
```

## 주요 기능

### 1. 인증 시스템
- JWT 기반 사용자 인증
- 비밀번호 해싱 (bcrypt)
- 사용자 회원가입/로그인/탈퇴

### 2. 학습 시스템 (파인만 학습법)
- 학습 단계별 흐름 관리
- 사용자 설명 분석 및 평가
- AI 맞춤 설명 생성
- RAG 기반 PDF 자료 검색

### 3. PDF 관리
- PDF 업로드 및 저장
- 폴더별 정리
- ChromaDB 기반 벡터 검색

### 4. 퀴즈 시스템
- PDF 기반 AI 퀴즈 생성
- 4지선다 및 서술형 문제 지원
- 간격 반복 학습 (Spaced Repetition)

### 5. 플래너
- 학습 목표 관리
- 일정 관리
- 학점 계산기

## 데이터베이스 스키마

### Users (사용자)
```sql
- id: UUID (PK)
- email: String (UNIQUE, NOT NULL)
- username: String (UNIQUE, NOT NULL)
- hashed_password: String (NOT NULL)
- created_at: DateTime
- updated_at: DateTime
- is_active: Boolean (default: True)
```

### ChatRooms (채팅방)
```sql
- id: UUID (PK)
- user_id: UUID (FK → users.id)
- pdf_id: UUID (FK → pdf_files.id, nullable)
- title: String (NOT NULL)
- created_at: DateTime
- updated_at: DateTime
- learning_phase: String (default: "home")
- current_concept: String (nullable)
- original_question: Text (nullable)
- knowledge_level: Integer (default: 0)
```

### Messages (메시지)
```sql
- id: UUID (PK)
- room_id: UUID (FK → chat_rooms.id)
- role: String ("user" or "assistant")
- content: Text
- created_at: DateTime
- phase: String (nullable)
- is_explanation: Boolean (default: False)
```

### Folders (폴더)
```sql
- id: UUID (PK)
- user_id: UUID (FK → users.id)
- name: String (NOT NULL)
- created_at: DateTime
```

### PDFFiles (PDF 파일)
```sql
- id: UUID (PK)
- user_id: UUID (FK → users.id)
- folder_id: UUID (FK → folders.id, nullable)
- filename: String (NOT NULL)
- original_filename: String (NOT NULL)
- file_path: String (NOT NULL)
- file_size: Integer (NOT NULL)
- page_count: Integer (nullable)
- uploaded_at: DateTime
```

### Goals (목표)
```sql
- id: UUID (PK)
- user_id: UUID (FK → users.id)
- title: String (NOT NULL)
- description: Text (nullable)
- deadline: DateTime (NOT NULL)
- is_completed: Boolean (default: False)
- created_at: DateTime
```

### Schedules (일정)
```sql
- id: UUID (PK)
- user_id: UUID (FK → users.id)
- date: DateTime (NOT NULL)
- title: String (NOT NULL)
- description: Text (nullable)
- start_time: String (nullable, HH:MM 형식)
- end_time: String (nullable, HH:MM 형식)
- is_completed: Boolean (default: False)
- color: BigInteger (nullable, Flutter Color.value)
```

### Subjects (과목)
```sql
- id: UUID (PK)
- user_id: UUID (FK → users.id)
- name: String (NOT NULL)
- credits: Float (NOT NULL)
- grade: String (NOT NULL, A+, A, B+, etc.)
- year: Integer (NOT NULL)
- semester: Integer (NOT NULL)
```

### Quizzes (퀴즈)
```sql
- id: UUID (PK)
- user_id: UUID (FK → users.id)
- quiz_name: String (NOT NULL)
- created_at: DateTime
- updated_at: DateTime
```

### QuizQuestions (퀴즈 문제)
```sql
- id: UUID (PK)
- quiz_id: UUID (FK → quizzes.id)
- question_text: Text (NOT NULL)
- question_type: String (default: "multiple_choice")
- question_order: Integer (NOT NULL)
- correct_answer: Text (nullable, 서술형용)
- image_data: Text (nullable, Base64 인코딩)
- created_at: DateTime
```

### QuizAnswers (퀴즈 선택지)
```sql
- id: UUID (PK)
- question_id: UUID (FK → quiz_questions.id)
- answer_text: Text (NOT NULL)
- is_correct: Boolean (default: False)
- answer_order: Integer (NOT NULL)
```

### UserProgress (학습 진척도)
```sql
- id: UUID (PK)
- user_id: UUID (FK → users.id)
- question_id: UUID (FK → quiz_questions.id)
- last_attempted: DateTime
- correct_count: Integer (default: 0)
- total_attempts: Integer (default: 0)
- next_review_date: DateTime (nullable)
```

## 관계도 (Relationships)

```
Users
├── ChatRooms (1:N)
├── Folders (1:N)
├── PDFFiles (1:N)
├── Goals (1:N)
├── Schedules (1:N)
├── Subjects (1:N)
├── Quizzes (1:N)
└── UserProgress (1:N)

ChatRooms
├── User (N:1)
├── PDFFile (N:1, nullable)
└── Messages (1:N)

Folders
├── User (N:1)
└── PDFFiles (1:N)

Quizzes
├── User (N:1)
└── QuizQuestions (1:N)

QuizQuestions
├── Quiz (N:1)
├── QuizAnswers (1:N)
└── UserProgress (1:N)
```

## API 엔드포인트

### 인증
- `POST /api/auth/register` - 회원가입
- `POST /api/auth/login` - 로그인
- `GET /api/auth/me` - 현재 사용자 정보
- `DELETE /api/auth/me` - 계정 삭제

### 채팅방
- `POST /api/rooms` - 채팅방 생성
- `GET /api/rooms` - 채팅방 목록 조회
- `GET /api/rooms/{room_id}/messages` - 메시지 조회
- `POST /api/rooms/{room_id}/messages` - 메시지 저장
- `DELETE /api/rooms/{room_id}` - 채팅방 삭제
- `POST /api/rooms/delete-multiple` - 여러 채팅방 삭제
- `PUT /api/rooms/{room_id}/link-pdf` - PDF 연결

### 학습
- `POST /api/learning/transition` - 학습 단계 전환
- `GET /api/learning/phase/{room_id}` - 현재 학습 단계 조회
- `POST /api/extract-keyword` - 키워드 추출
- `POST /api/rooms/{room_id}/initialize-learning` - 학습 초기화

### PDF 관리
- `POST /api/pdf/upload` - PDF 업로드
- `GET /api/pdf/list` - PDF 목록 조회
- `GET /api/pdf/{pdf_id}/usage` - PDF 사용 현황
- `DELETE /api/pdf/{pdf_id}` - PDF 삭제
- `PUT /api/pdf/{pdf_id}/move` - PDF 이동

### 폴더 관리
- `POST /api/folders/create` - 폴더 생성
- `GET /api/folders/list` - 폴더 목록 조회
- `PUT /api/folders/{folder_id}` - 폴더 이름 변경
- `DELETE /api/folders/{folder_id}` - 폴더 삭제

### 플래너
- Goals: `GET/POST/PUT/DELETE /api/planner/goals`
- Schedules: `GET/POST/PUT/DELETE /api/planner/schedules`
- Subjects: `GET/POST/PUT/DELETE /api/planner/subjects`

### 퀴즈
- `GET /api/users/{user_id}/quizzes` - 퀴즈 목록 조회
- `POST /api/quizzes` - 퀴즈 생성
- `PUT /api/quizzes/{quiz_id}` - 퀴즈 수정
- `DELETE /api/quizzes/{quiz_id}` - 퀴즈 삭제
- `POST /api/quizzes/generate-from-pdf` - PDF에서 퀴즈 생성

### 학습 진척도
- `POST /api/progress` - 진척도 기록
- `GET /api/users/{user_id}/progress` - 진척도 조회

### WebSocket
- `WS /ws/chat/{room_id}` - 실시간 채팅

## 기술 스택

- **Framework**: FastAPI
- **Database**: PostgreSQL (SQLAlchemy ORM)
- **Vector DB**: ChromaDB
- **AI Model**: Ollama (llama3.1:8b)
- **Authentication**: JWT (PyJWT)
- **Password Hashing**: bcrypt
- **PDF Processing**: PyPDF2
- **Embeddings**: sentence-transformers

## 환경 설정

1. `.env` 파일 생성:
```env
DATABASE_URL=postgresql://user:password@localhost:5432/dbname
SECRET_KEY=your-secret-key-here
```

2. 의존성 설치:
```bash
pip install -r requirements.txt
```

3. 서버 실행:
```bash
python run.py
```

## 데이터베이스 마이그레이션

마이그레이션 스크립트는 `migrations/` 폴더에 있습니다. 필요시 순서대로 실행:

```bash
python migrations/migrate_add_original_question.py
python migrations/migrate_add_planner_tables.py
python migrations/migrate_add_quiz_tables.py
python migrations/migrate_add_quiz_image.py
python migrations/migrate_fix_schedule_color.py
```

