NAME = inception

COMPOSE = docker-compose -f srcs/docker-compose.yml

DATA_PATH = /home/sellyani/data

all: up

up:
	@echo " Starting project..."
	@mkdir -p $(DATA_PATH)/mariadb
	@mkdir -p $(DATA_PATH)/wordpress
	@$(COMPOSE) up --build

down:
	@echo " Stopping containers..."
	@$(COMPOSE) down

clean:
	@echo " Cleaning containers..."
	@$(COMPOSE) down -v --remove-orphans

fclean: clean
	@echo " Full clean (volumes + data)..."
	@docker volume rm srcs_mariadb_data srcs_wordpress_data 2>/dev/null || true
	@sudo rm -rf $(DATA_PATH)/mariadb
	@sudo rm -rf $(DATA_PATH)/wordpress

re: fclean all

ps:
	@docker ps

logs:
	@$(COMPOSE) logs
