.PHONY: up down gen seed test logs

up:
	docker compose up -d --build

down:
	docker compose down

gen:
	bash scripts/gen_all.sh

seed:
	bash scripts/seed_demo_data.sh

test:
	cd shopsaathi_server && dart test
	cd shopsaathi_flutter && flutter test

logs:
	docker compose logs -f
