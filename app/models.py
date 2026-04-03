from dataclasses import dataclass, field
from datetime import datetime


@dataclass(frozen=True)
class NewsArticle:
    article_id: str
    title: str
    source: str
    published_at: datetime
    body: str
    tags: list[str] = field(default_factory=list)


@dataclass(frozen=True)
class NewsChunk:
    article_id: str
    chunk_id: str
    text: str
    order: int


@dataclass(frozen=True)
class RetrievedChunk:
    chunk: NewsChunk
    score: int

