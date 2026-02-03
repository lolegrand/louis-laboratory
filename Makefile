CORE=compose/core/compose.yml
APPS=compose/apps/compose.yml

.PHONY: up down ps logs restart

up:
	docker compose -f $(CORE) up -d --remove-orphans
	docker compose -f $(APPS) up -d --remove-orphans

down:
	docker compose -f $(APPS) down -v
	docker compose -f $(CORE) down -v

ps:
	docker compose -f $(CORE) ps

logs:
	docker compose -f $(CORE) logs -f --tail=200

restart:
	docker compose -f $(CORE) restart
