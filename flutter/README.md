# Pludy - Flutter 학습 플랫폼

Pludy는 AI 기반 학습 플랫폼으로, 파인만 학습법을 활용한 대화형 학습과 퀴즈 생성 기능을 제공합니다.

## 프로젝트 구조

```
lib/
├── config/              # 앱 설정
│   └── app_config.dart  # API URL, 타임아웃 등 설정
│
├── models/              # 데이터 모델
│   ├── chat_models.dart          # 채팅 관련 모델
│   ├── learning_models.dart      # 학습 관련 모델
│   ├── quiz_models.dart          # 퀴즈 관련 모델
│   ├── user_model.dart           # 사용자 모델
│   └── planner_models/           # 계획 관련 모델
│       ├── goal.dart
│       ├── schedule.dart
│       ├── subject.dart
│       └── planner_models.dart
│
├── providers/           # 상태 관리 (Provider 패턴)
│   ├── theme_provider.dart  # 테마 관리 (다크모드)
│   └── user_provider.dart   # 사용자 정보 관리
│
├── screens/             # 화면 (UI)
│   ├── ai_screen/              # AI 학습 화면들
│   │   ├── knowledge_check_screen.dart      # 지식 확인
│   │   ├── first_explanation_screen.dart    # 첫 번째 설명
│   │   ├── first_reflection_screen.dart     # 첫 번째 성찰
│   │   ├── ai_explanation_screen.dart       # AI 설명
│   │   ├── second_explanation_screen.dart   # 두 번째 설명
│   │   ├── second_reflection_screen.dart    # 두 번째 성찰
│   │   └── evaluation_screen.dart           # 평가
│   │
│   ├── auth/                  # 인증 화면
│   │   └── auth_screen.dart   # 로그인/회원가입
│   │
│   ├── chat/                  # 채팅 화면
│   │   └── chat_screen.dart   # AI 채팅 메인 화면
│   │
│   ├── file/                  # 파일 관리 화면
│   │   ├── fileview_screen.dart      # 파일 목록
│   │   └── pdf_viewer_screen.dart    # PDF 뷰어
│   │
│   ├── planner_screens/       # 계획 관련 화면
│   │   ├── planner_screen.dart
│   │   ├── goal_dialog.dart
│   │   ├── schedule_dialog.dart
│   │   └── ...
│   │
│   ├── quiz/                  # 퀴즈 관련 화면
│   │   ├── quiz_home_screen.dart        # 퀴즈 홈
│   │   ├── quiz_create_screen.dart      # 퀴즈 생성
│   │   ├── quiz_edit_screen.dart        # 퀴즈 수정
│   │   ├── quiz_play_screen.dart         # 퀴즈 플레이
│   │   ├── quiz_result_screen.dart       # 퀴즈 결과
│   │   ├── ai_quiz_generate_screen.dart # AI 퀴즈 생성
│   │   └── ai_quiz_preview_screen.dart  # AI 퀴즈 미리보기
│   │
│   ├── settings/              # 설정 화면
│   │   ├── settings_screen.dart
│   │   └── privacy_policy_screen.dart
│   │
│   ├── main_navigation_screen.dart  # 메인 네비게이션 (하단 탭)
│   └── splash_screen.dart           # 스플래시 화면
│
└── services/            # 비즈니스 로직 및 API 통신
    ├── api_service.dart         # 공통 API 서비스
    ├── speech_service.dart      # 음성 인식 서비스
    │
    ├── auth/                    # 인증 서비스
    │   ├── auth.dart            # 정적 인증 메서드
    │   └── auth_service.dart    # 인증 서비스 클래스
    │
    ├── chat/                    # 채팅 서비스
    │   └── websocket_service.dart  # WebSocket 통신
    │
    ├── quiz/                    # 퀴즈 서비스
    │   ├── ai_quiz_service.dart     # AI 퀴즈 생성
    │   ├── quiz_api_service.dart    # 퀴즈 API 통신
    │   └── quiz_service.dart        # 퀴즈 비즈니스 로직
    │
    └── planner_services/        # 계획 서비스
        ├── goal_service.dart
        ├── schedule_service.dart
        └── ...
```

## 중요 코드 설명

### 1. 앱 진입점 (`main.dart`)

```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // 테마 프로바이더 초기화 및 저장된 테마 로드
  final themeProvider = ThemeProvider();
  await themeProvider.loadTheme();
  
  runApp(MyApp(themeProvider: themeProvider));
}
```

**주요 기능:**
- `ThemeProvider`와 `UserProvider`를 전역으로 제공
- 라이트/다크 테마 지원
- AI 학습 화면 라우팅 설정

**라우팅:**
- `/knowledge_check`: 지식 확인 화면
- `/first_explanation`: 첫 번째 설명 화면
- `/first_reflection`: 첫 번째 성찰 화면
- `/ai_explanation`: AI 설명 화면
- `/second_explanation`: 두 번째 설명 화면
- `/second_reflection`: 두 번째 성찰 화면
- `/evaluation`: 평가 화면

### 2. 설정 관리 (`config/app_config.dart`)

```dart
class AppConfig {
  static const String baseUrl = 'http://192.168.219.102:8000';
  static const String wsUrl = 'ws://192.168.219.102:8000';
  
  static const int connectionTimeout = 60;
  static const int receiveTimeout = 100;
}
```

**설명:**
- API 서버 URL과 WebSocket URL 설정
- 타임아웃 설정
- **주의**: 배포 시 실제 서버 URL로 변경 필요

### 3. 인증 서비스 (`services/auth/`)

#### `auth.dart` (정적 메서드)
```dart
class AuthService {
  static Future<Map<String, dynamic>> login(String email, String password)
  static Future<Map<String, dynamic>> register(String email, String username, String password)
  static Future<String?> getToken()
  static Future<Map<String, String>> getAuthHeaders()
  static Future<bool> isLoggedIn()
  static Future<void> logout()
}
```

**용도:**
- 간단한 인증 작업에 사용
- API 호출 시 인증 헤더 생성

#### `auth_service.dart` (인스턴스 메서드)
```dart
class AuthService {
  Future<AuthToken> login({required String email, required String password})
  Future<AuthToken> register({required String username, required String email, required String password})
  Future<User> getCurrentUser()
}
```

**용도:**
- 복잡한 인증 플로우에 사용
- `UserProvider`에서 주로 사용

### 4. API 서비스 (`services/api_service.dart`)

**주요 메서드:**

```dart
// 채팅방 관리
static Future<List<ChatRoom>> getChatRooms()
static Future<ChatRoom> createChatRoom(String title)
static Future<List<Message>> getMessages(String roomId)
static Future<bool> deleteChatRoom(String roomId)

// 학습 관련
static Future<void> saveMessage(String roomId, String content, String phase)
static Future<PhaseInfo> getLearningPhase(String roomId)
static Future<void> transitionPhase(String roomId, String? nextPhase)

// 파일 관리
static Future<List<PDFFile>> getPDFList({String? folderId})
static Future<PDFFile?> uploadPDFFile(String filePath, {String? folderId})
static Future<bool> deletePDF(String pdfId)
```

**특징:**
- 모든 API 호출에 자동으로 인증 헤더 추가
- 에러 처리 및 타임아웃 관리

### 5. WebSocket 서비스 (`services/chat/websocket_service.dart`)

```dart
class WebSocketService {
  void connectToRoom(String roomId, Function(Map<String, dynamic>) onMessage)
  void sendMessage(String message)
  void disconnect()
}
```

**용도:**
- 실시간 AI 채팅 통신
- 스트리밍 응답 처리

### 6. 상태 관리 (`providers/`)

#### `ThemeProvider`
```dart
class ThemeProvider extends ChangeNotifier {
  ThemeMode get themeMode
  bool get isDarkMode
  Future<void> loadTheme()
  void toggleTheme(bool isDark)
}
```

**기능:**
- 다크모드 토글
- 테마 설정 영구 저장 (SharedPreferences)

#### `UserProvider`
```dart
class UserProvider extends ChangeNotifier {
  String? get userId
  String? get username
  List<Quiz> get quizzes
  
  Future<void> initialize()
  Future<bool> login(String email, String password)
  Future<bool> register(String username, String email, String password)
  Future<void> logout()
  Future<void> loadQuizzes()
}
```

**기능:**
- 사용자 정보 관리
- 퀴즈 목록 관리
- 인증 상태 관리

### 7. AI 학습 플로우 (`screens/ai_screen/`)

**파인만 학습법 기반 7단계 플로우:**

1. **KnowledgeCheckScreen**: 개념에 대한 지식 확인
2. **FirstExplanationScreen**: 사용자가 직접 설명 작성
3. **FirstReflectionScreen**: 첫 번째 설명에 대한 성찰
4. **AIExplanationScreen**: AI가 제공하는 설명
5. **SecondExplanationScreen**: 개선된 설명 작성
6. **SecondReflectionScreen**: 두 번째 설명에 대한 성찰
7. **EvaluationScreen**: 최종 평가

**특징:**
- 각 단계는 이전 단계의 데이터를 받아서 진행
- WebSocket을 통한 실시간 AI 응답
- 음성 인식 지원 (SpeechService)

### 8. 퀴즈 시스템 (`screens/quiz/`)

**주요 화면:**
- `quiz_home_screen.dart`: 퀴즈 목록 및 관리
- `quiz_create_screen.dart`: 수동 퀴즈 생성
- `ai_quiz_generate_screen.dart`: PDF에서 AI 퀴즈 자동 생성
- `quiz_play_screen.dart`: 퀴즈 풀기
- `quiz_result_screen.dart`: 결과 확인

**서비스:**
- `ai_quiz_service.dart`: PDF 파일에서 AI가 퀴즈 생성
- `quiz_api_service.dart`: 퀴즈 CRUD API 통신
- `quiz_service.dart`: 퀴즈 비즈니스 로직

### 9. 파일 관리 (`screens/file/`)

**기능:**
- PDF 파일 업로드 및 관리
- 폴더 생성 및 관리
- PDF 뷰어 (Syncfusion)
- PDF에서 텍스트 선택하여 AI 학습 시작

## 테마 시스템

**라이트 테마:**
- Primary: Black
- Background: Grey.shade50
- Surface: White

**다크 테마:**
- Primary: White
- Background: Grey.shade900
- Surface: Grey.shade800

테마는 `ThemeProvider`를 통해 관리되며, 설정 화면에서 사용자가 변경할 수 있습니다.

## 주요 의존성

```yaml
dependencies:
  provider: ^6.1.5              # 상태 관리
  http: ^1.5.0                  # HTTP 통신
  web_socket_channel: ^3.0.3    # WebSocket 통신
  shared_preferences: ^2.5.3    # 로컬 저장소
  file_picker: ^10.3.3          # 파일 선택
  speech_to_text: ^7.3.0        # 음성 인식
  syncfusion_flutter_pdfviewer: ^31.2.12  # PDF 뷰어
  flutter_markdown: ^0.7.7+1    # Markdown 렌더링
  table_calendar: ^3.2.0        # 캘린더
```

## 실행 방법

1. **의존성 설치**
   ```bash
   flutter pub get
   ```

2. **서버 URL 설정**
   - `lib/config/app_config.dart`에서 `baseUrl`과 `wsUrl` 수정

3. **실행**
   ```bash
   flutter run
   ```

## 주요 기능

-  사용자 인증 (로그인/회원가입)
-  AI 기반 대화형 학습 (파인만 학습법)
-  PDF 업로드 및 관리
-  AI 퀴즈 자동 생성
-  수동 퀴즈 생성 및 관리
-  학습 계획 관리 (목표, 일정, 시간표)
-  다크모드 지원
-  실시간 채팅 (WebSocket)

## 개발 가이드

### 새로운 화면 추가
1. `lib/screens/` 하위 적절한 폴더에 파일 생성
2. `main.dart`의 `onGenerateRoute`에 라우트 추가 (필요시)

### 새로운 API 추가
1. `lib/services/api_service.dart`에 메서드 추가
2. 인증 헤더는 `AuthService.getAuthHeaders()` 사용

### 상태 관리 추가
1. `lib/providers/`에 새로운 Provider 생성
2. `main.dart`의 `MultiProvider`에 추가

## 라이선스

이 프로젝트는 교육 목적으로 개발되었습니다.
