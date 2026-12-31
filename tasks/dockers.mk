

compose-up-force:
	docker compose --env-file env/local.env up -d --force-recreate $(SERVICE_NAME)
	
compose-up-build:
	docker compose --env-file env/local.env  up -d --build --force-recreate biomistral

compose-up:
	docker compose --env-file env/local.env  up -d $(SERVICE_NAME)

inspect-network: #isset-CONTAINER_NAME
	docker inspect $(CONTAINER_NAME) --format='{{json .NetworkSettings.Networks}}' | jq


# docker compose --env-file env/local.env -v down prometheus

inspect-volume: #isset-_NAME
	docker volume inspect $(VOLUME_NAME)

inspect-health: isset-CONTAINER_NAME
	docker inspect $(CONTAINER_NAME) --format='{{json .State.Health}}' | jq

inspect-all: isset-CONTAINER_NAME
	docker inspect $(CONTAINER_NAME) 