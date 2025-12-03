import PyPDF2
from typing import Optional, Union
from io import BytesIO

def extract_text_from_pdf(pdf_file: Union[BytesIO, any]) -> Optional[str]:
    try:
        if isinstance(pdf_file, BytesIO):
            pdf_reader = PyPDF2.PdfReader(pdf_file)
        else:
            pdf_reader = PyPDF2.PdfReader(pdf_file.file)
        
        text_content = []
        for page_num in range(len(pdf_reader.pages)):
            page = pdf_reader.pages[page_num]
            text = page.extract_text()
            if text:
                text_content.append(text)
        
        full_text = "\n".join(text_content)
        
        if not full_text.strip():
            return None
            
        print(f"✅ PDF 추출 완료: {len(full_text)} 글자")
        return full_text
        
    except Exception as e:
        print(f"❌ PDF 텍스트 추출 오류: {e}")
        return None

def truncate_text(text: str, max_tokens: int = 3000) -> str:
    max_chars = max_tokens * 4
    if len(text) <= max_chars:
        return text
    
    truncated = text[:max_chars]
    last_period = truncated.rfind('.')
    
    if last_period > 0:
        truncated_text = truncated[:last_period + 1]
        print(f"✂️ 텍스트 자름: {len(text)} → {len(truncated_text)} 글자")
        return truncated_text
    
    print(f"✂️ 텍스트 자름: {len(text)} → {max_chars} 글자")
    return truncated

