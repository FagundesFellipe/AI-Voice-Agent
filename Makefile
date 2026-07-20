.PHONY: help dev setup db api frontend up down logs lint format format-check fix typecheck check ci test test-x test-v clean

# Cores para output
CYAN := \033[36m
RESET := \033[0m

##@ Geral
help: ## Mostra esta mensagem de ajuda
	@awk 'BEGIN {FS = ":.*##"; printf "\nUso:\n  make $(CYAN)<comando>$(RESET)\n"} /^[a-zA-Z_-]+:.*?##/ { printf "  $(CYAN)%-15s$(RESET) %s\n", $$1, $$2 } /^##@/ { printf "\n%s\n", substr($$0, 5) } ' $(MAKEFILE_LIST)

##@ Geral
setup: ## Cria .venv e instala dependências
	uv venv
	uv pip install -e ".[dev]"	


##@ Testes de qualidade

lint: ## Encontra problemas de sintaxe
	uv run ruff check .

format: ## Formata o código -- ALTERA arquivos
	uv run ruff format --check .

fix: ## Corrige problema automáticamente -- ALTERA arquivos
	uv run ruff check --fix .

typecheck: ## Verifica tipos estáticos -- NÃO ALTERA arquivos
	uv run pyright src/

check: ## Executa verificação completa (Lint + Format + Types) -- NÃO ALTERA arquivos	
	uv run ruff check . && uv run ruff format --check . && uv run pyright src/

ci: ## CI/CD: Verifica tudo + roda testes - NÃO ALTERA arquivos	
	uv run ruff check . && uv run ruff format --check . && uv run pyright src/ && uv run pytest


##@ Testes Unitários

test: ## Roda todos os testes
	uv run pytest

test-v:	## Roda todos os testes com output verboso
	uv run pytest -v