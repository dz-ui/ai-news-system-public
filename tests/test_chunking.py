from app.config import Settings
from app.repositories import InMemoryNewsRepository
from app.services import NewsRagService, TextChunker


def test_chunker_returns_reasonable_chunks() -> None:
    chunker = TextChunker(Settings(chunk_size=4, chunk_overlap=1, max_chunks_per_article=10))
    chunks = chunker.chunk("one two three four five six seven")
    assert chunks[0] == "one two three four"
    assert chunks[1] == "four five six seven"


def test_answer_returns_citations() -> None:
    repo = InMemoryNewsRepository()
    service = NewsRagService(repo, Settings(chunk_size=5, chunk_overlap=1))
    service.ingest_article(
        title="AI news pipeline",
        source="sample",
        published_at=__import__("datetime").datetime.utcnow(),
        body="retrieval quality depends on chunking reranking citations and context handling",
    )
    result = service.answer("How do you improve retrieval quality?")
    assert result["citations"]
