import os

import pytest

import app


@pytest.fixture
def client(monkeypatch):
    monkeypatch.setattr(app, "DEMO_MODE", True)
    return app.app.test_client()


def test_health_includes_release_identifier(client, monkeypatch):
    monkeypatch.setattr(app, "RELEASE_VERSION", "test-sha")

    response = client.get("/health")

    assert response.status_code == 200
    assert response.json["ok"] is True
    assert response.json["release"] == "test-sha"


def test_reports_returns_demo_data(client):
    response = client.get("/reportes?limit=1")

    assert response.status_code == 200
    assert response.json["mode"] == "demo"
    assert response.json["table"] == "ReportesColoniasP07"
    assert response.json["count"] == 1


def test_invalid_limit_returns_bad_request(client):
    response = client.get("/reportes?limit=no-es-numero")

    assert response.status_code == 400
    assert response.json["ok"] is False


def test_controlled_failure_for_pipeline_gate():
    if os.getenv("CI_SIMULATE_TEST_FAILURE") == "true":
        pytest.fail("Falla controlada: la etapa de pruebas debe bloquear el despliegue")
