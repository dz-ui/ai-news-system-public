from dataclasses import dataclass


@dataclass(frozen=True)
class Settings:
    app_name: str = "AI News RAG System"
    max_chunks_per_article: int = 8
    chunk_size: int = 240
    chunk_overlap: int = 40
