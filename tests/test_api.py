from fastapi.testclient import TestClient

from app.main import app


client = TestClient(app)


def test_list_articles_returns_seeded_feed() -> None:
    response = client.get("/articles")
    assert response.status_code == 200
    payload = response.json()
    assert isinstance(payload, list)
    assert len(payload) >= 3
    assert {"article_id", "title", "source", "published_at", "excerpt", "tags"} <= set(payload[0])


def test_ask_returns_rich_citations() -> None:
    response = client.post(
        "/ask",
        json={"question": "How do tool calling and evaluation loops change developer workflows?"},
    )
    assert response.status_code == 200
    payload = response.json()
    assert payload["citations"]
    assert {"article_id", "chunk_id", "score", "preview", "title", "source"} <= set(
        payload["citations"][0]
    )
