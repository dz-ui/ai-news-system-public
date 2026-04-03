from __future__ import annotations

from datetime import datetime
from re import findall
from uuid import uuid4

from .config import Settings
from .models import NewsArticle, NewsChunk, RetrievedChunk
from .repositories import InMemoryNewsRepository


class TextChunker:
    def __init__(self, settings: Settings) -> None:
        self._settings = settings

    def chunk(self, text: str) -> list[str]:
        words = text.split()
        if not words:
            return []

        chunk_size = self._settings.chunk_size
        overlap = self._settings.chunk_overlap
        chunks: list[str] = []
        start = 0

        while start < len(words):
            end = min(len(words), start + chunk_size)
            chunks.append(" ".join(words[start:end]))
            if end == len(words):
                break
            start = max(end - overlap, start + 1)

        return chunks[: self._settings.max_chunks_per_article]


class NewsRagService:
    def __init__(self, repository: InMemoryNewsRepository, settings: Settings | None = None) -> None:
        self._repo = repository
        self._settings = settings or Settings()
        self._chunker = TextChunker(self._settings)

    def ingest_article(
        self,
        title: str,
        source: str,
        published_at: datetime,
        body: str,
        tags: list[str] | None = None,
    ) -> NewsArticle:
        article = NewsArticle(
            article_id=str(uuid4()),
            title=title,
            source=source,
            published_at=published_at,
            body=body,
            tags=tags or [],
        )
        chunks = [
            NewsChunk(
                article_id=article.article_id,
                chunk_id=f"{article.article_id}:{index}",
                text=chunk_text,
                order=index,
            )
            for index, chunk_text in enumerate(self._chunker.chunk(body))
        ]
        self._repo.add_article(article, chunks)
        return article

    def answer(self, question: str) -> dict:
        query_terms = {term.lower() for term in findall(r"[A-Za-z0-9_]+", question)}
        scored: list[RetrievedChunk] = []

        for chunk in self._repo.list_chunks():
            text_terms = {term.lower() for term in findall(r"[A-Za-z0-9_]+", chunk.text)}
            overlap = len(query_terms & text_terms)
            if overlap:
                scored.append(RetrievedChunk(chunk=chunk, score=overlap))

        scored.sort(key=lambda item: (-item.score, item.chunk.order, item.chunk.chunk_id))
        top_chunks = scored[:3]

        if not top_chunks:
            return {
                "answer": "No relevant context found in the ingested news set.",
                "citations": [],
            }

        citations = [
            {
                "article_id": item.chunk.article_id,
                "chunk_id": item.chunk.chunk_id,
                "score": item.score,
                "preview": item.chunk.text[:180],
                "title": self._repo.get_article(item.chunk.article_id).title,
                "source": self._repo.get_article(item.chunk.article_id).source,
            }
            for item in top_chunks
        ]
        answer = " ".join(citation["preview"] for citation in citations)
        return {"answer": answer, "citations": citations}
