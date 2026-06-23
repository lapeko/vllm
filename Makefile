.PHONY: down qwen coder llama current

CONTAINER=vllm

down:
	docker compose down

qwen: down
	docker compose --env-file .env --env-file .env.qwen up -d
	docker logs -f $(CONTAINER)

coder: down
	docker compose --env-file .env --env-file .env.coder up -d
	docker logs -f $(CONTAINER)

current:
	@PORT=$$(docker port $(CONTAINER) 8000/tcp | awk -F: 'NR==1 {print $$NF}'); \
	echo "http://127.0.0.1:$$PORT/v1/models"; \
	curl -s http://127.0.0.1:$$PORT/v1/models | jq