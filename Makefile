NAME=inception

all: up

up:
	cd srcs && docker compose up -d --build

down:
	cd srcs && docker compose down

clean: down
	docker system prune -af --volumes

ps:
	cd srcs && docker compose ps

logs:
	cd srcs && docker compose logs -f

re: clean up

.PHONY: all up down clean ps logs re
