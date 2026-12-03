"""
Database abstraction layer.

Supports two backends:
  - DynamoDB: set TABLE_NAME env var
  - PostgreSQL (RDS): set DATABASE_URL or individual DB variables

PostgreSQL supports:
  - Standard PostgreSQL connection strings
  - JSON credentials from AWS Secrets Manager
  - Individual ECS environment variables:
      DB_HOST
      DB_PORT
      DB_NAME
      DB_USERNAME
      DB_PASSWORD

PostgreSQL takes precedence if both backends are configured.
"""

import os
import json

_backend = None


def _get_backend():
    global _backend

    if _backend is not None:
        return _backend

    if os.environ.get("DATABASE_URL") or os.environ.get("DB_HOST"):
        _backend = _init_postgres()

    elif os.environ.get("TABLE_NAME"):
        _backend = _init_dynamodb()

    else:
        raise RuntimeError(
            "Set TABLE_NAME (DynamoDB), DATABASE_URL or DB_HOST (PostgreSQL)"
        )

    return _backend


# -- DynamoDB backend --

def _init_dynamodb():
    import boto3

    table = boto3.resource("dynamodb").Table(os.environ["TABLE_NAME"])

    def put(short_id: str, url: str):
        table.put_item(
            Item={"id": short_id, "url": url, "clicks": 0}
        )

    def get(short_id: str):
        resp = table.get_item(Key={"id": short_id})
        return resp.get("Item")

    def incr(short_id: str):
        table.update_item(
            Key={"id": short_id},
            UpdateExpression="SET clicks = if_not_exists(clicks, :zero) + :one",
            ExpressionAttributeValues={":one": 1, ":zero": 0},
        )

    return {
        "put": put,
        "get": get,
        "incr": incr,
        "type": "dynamodb"
    }


# -- PostgreSQL backend --

def _init_postgres():
    import psycopg2
    from psycopg2.extras import RealDictCursor

    database_url = os.environ.get("DATABASE_URL")

    # AWS ECS individual environment variables
    if not database_url:
        conn = psycopg2.connect(
            host=os.environ["DB_HOST"],
            port=os.environ.get("DB_PORT", "5432"),
            dbname=os.environ["DB_NAME"],
            user=os.environ["DB_USERNAME"],
            password=os.environ["DB_PASSWORD"],
            sslmode="require",
            connect_timeout=10
        )

    # AWS Secrets Manager JSON credentials
    elif database_url.strip().startswith("{"):
        secret = json.loads(database_url)

        conn = psycopg2.connect(
            host=secret["host"],
            port=secret["port"],
            dbname=secret["dbname"],
            user=secret["username"],
            password=secret["password"],
            sslmode="require",
            connect_timeout=10
        )

    # Standard PostgreSQL connection string (local development)
    else:
        conn = psycopg2.connect(
            database_url,
            connect_timeout=10
        )

    conn.autocommit = True

    # Create URLs table if it does not exist
    with conn.cursor() as cur:
        cur.execute("""
            CREATE TABLE IF NOT EXISTS urls (
                id         TEXT PRIMARY KEY,
                url        TEXT NOT NULL,
                clicks     INTEGER NOT NULL DEFAULT 0,
                created_at TIMESTAMP DEFAULT NOW()
            )
        """)

    def put(short_id: str, url: str):
        with conn.cursor() as cur:
            cur.execute(
                "INSERT INTO urls (id, url) VALUES (%s, %s) "
                "ON CONFLICT (id) DO UPDATE SET url = %s",
                (short_id, url, url),
            )

    def get(short_id: str):
        with conn.cursor(cursor_factory=RealDictCursor) as cur:
            cur.execute(
                "SELECT id, url, clicks FROM urls WHERE id = %s",
                (short_id,)
            )
            return cur.fetchone()

    def incr(short_id: str):
        with conn.cursor() as cur:
            cur.execute(
                "UPDATE urls SET clicks = clicks + 1 WHERE id = %s",
                (short_id,)
            )

    return {
        "put": put,
        "get": get,
        "incr": incr,
        "type": "postgres"
    }


def put_mapping(short_id: str, url: str):
    _get_backend()["put"](short_id, url)


def get_mapping(short_id: str):
    return _get_backend()["get"](short_id)


def increment_clicks(short_id: str):
    _get_backend()["incr"](short_id)


def get_backend_type() -> str:
    return _get_backend()["type"]