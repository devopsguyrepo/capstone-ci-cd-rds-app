import pytest

from web_app import app, get_db_connection


def test_health_ok(monkeypatch):
    """Health endpoint returns healthy when the database is reachable."""

    class DummyCursor:
        def execute(self, query):
            pass

        def fetchone(self):
            return (1,)

        def close(self):
            pass

    class DummyConnection:
        def cursor(self):
            return DummyCursor()

        def close(self):
            pass

    monkeypatch.setattr(
        "web_app.get_db_connection",
        lambda: DummyConnection(),
    )

    client = app.test_client()
    resp = client.get("/health")

    assert resp.status_code == 200
    assert resp.get_json() == {"status": "healthy"}


def test_health_hides_database_error(monkeypatch):
    """Health endpoint must not expose internal database errors."""

    def failing_connection():
        raise RuntimeError("Sensitive database connection details")

    monkeypatch.setattr(
        "web_app.get_db_connection",
        failing_connection,
    )

    client = app.test_client()
    resp = client.get("/health")

    assert resp.status_code == 500
    assert resp.get_json() == {"status": "unhealthy"}
    assert b"Sensitive database connection details" not in resp.data


def test_missing_db_password_raises_error(monkeypatch):
    """Database connection must not fall back to a hardcoded password."""

    monkeypatch.delenv("DB_PASSWORD", raising=False)

    with pytest.raises(
        RuntimeError,
        match="DB_PASSWORD environment variable is not configured",
    ):
        get_db_connection()
