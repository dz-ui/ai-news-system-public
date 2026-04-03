from collections import defaultdict

from .models import NewsArticle, NewsChunk


class InMemoryNewsRepository:
    def __init__(self) -> None:
        self._articles: dict[str, NewsArticle] = {}
        self._chunks_by_article: dict[str, list[NewsChunk]] = defaultdict(list)

    def add_article(self, article: NewsArticle, chunks: list[NewsChunk]) -> None:
        self._articles[article.article_id] = article
        self._chunks_by_article[article.article_id] = list(chunks)

    def get_article(self, article_id: str) -> NewsArticle | None:
        return self._articles.get(article_id)

    def list_articles(self) -> list[NewsArticle]:
        return list(self._articles.values())

    def list_chunks(self) -> list[NewsChunk]:
        chunks: list[NewsChunk] = []
        for article_chunks in self._chunks_by_article.values():
            chunks.extend(article_chunks)
        return chunks

