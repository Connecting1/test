import uvicorn
from app.api.main import app, LOCAL_IP

if __name__ == "__main__":
    print("="*50)
    print(f"🚀 파인만 학습법 서버 시작")
    print(f"📍 Local IP: http://{LOCAL_IP}:8000")
    print(f"📍 Localhost: http://localhost:8000")
    print(f"🧪 Ollama 테스트: http://localhost:8000/test-ollama")
    print(f"📚 API 문서: http://localhost:8000/docs")
    print("="*50)
    print("📌 학습 API:")
    print(f"  - 현재 단계: GET /api/learning/phase/{{room_id}}")
    print(f"  - 단계 전환: POST /api/learning/transition")
    print("="*50)
    
    uvicorn.run(app, host="0.0.0.0", port=8000, log_level="info")

