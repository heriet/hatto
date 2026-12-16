bash:
	docker compose run dev bash

build-dev:
	docker compose run dev cargo build

clippy:
	docker compose run dev cargo clippy
