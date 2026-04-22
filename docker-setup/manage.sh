#!/usr/bin/env bash
set -euo pipefail

CMD=${1:-help}

case "$CMD" in
  up)
    docker compose up -d
    echo "financials-db started on port 5433"
    ;;
  down)
    docker compose down
    ;;
  logs)
    docker compose logs -f financials-db
    ;;
  psql)
    source .env
    docker exec -it financials-db psql -U "$POSTGRES_USER" -d public_firms_financials
    ;;
  reset)
    echo "This will DELETE all data. Press Ctrl+C to cancel, Enter to continue."
    read -r
    docker compose down -v
    docker compose up -d
    ;;
  status)
    docker compose ps
    ;;
  *)
    echo "Usage: ./manage.sh [up|down|logs|psql|reset|status]"
    ;;
esac
