from datetime import datetime, timezone

from fastapi import FastAPI
from pydantic import BaseModel, Field

from .config import Settings
from .repositories import InMemoryNewsRepository
from .services import NewsRagService


class ArticleIn(BaseModel):
    title: str
    source: str
    body: str
    published_at: datetime = Field(default_factory=lambda: datetime.now(timezone.utc))
    tags: list[str] = Field(default_factory=list)


class AskIn(BaseModel):
    question: str


repo = InMemoryNewsRepository()
service = NewsRagService(repo, Settings())
app = FastAPI(title="AI News RAG System")


@app.get("/health")
def health() -> dict:
    return {"status": "ok"}


@app.post("/articles")
def ingest_article(payload: ArticleIn) -> dict:
    article = service.ingest_article(
        title=payload.title,
        source=payload.source,
        published_at=payload.published_at,
        body=payload.body,
        tags=payload.tags,
    )
    return {"article_id": article.article_id, "title": article.title}


@app.get("/articles/{article_id}")
def get_article(article_id: str) -> dict:
    article = repo.get_article(article_id)
    if article is None:
        return {"found": False}
    return {
        "found": True,
        "article_id": article.article_id,
        "title": article.title,
        "source": article.source,
        "published_at": article.published_at,
        "tags": article.tags,
    }


@app.post("/ask")
def ask(payload: AskIn) -> dict:
    return service.answer(payload.question)


def seed_sample_content() -> None:
    service.ingest_article(
        title="OpenAI releases new embeddings guidance for structured retrieval",
        source="sample-news",
        published_at=datetime.now(timezone.utc),
        body=(
            "The team improved retrieval quality by tightening chunk size, adding reranking, "
            "and using prompt instructions that force citations. The article also mentions "
            "observability, query logs, and regression checks for answer quality."
        ),
        tags=["openai", "retrieval", "langchain"],
    )


seed_sample_content()
