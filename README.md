# ia-dev — AI Agent Development Template

Template para desarrollo multi-agente con **OpenSpec**, **Ponytail**, y **Graphify**.

Cada nuevo proyecto clona este repo y la IA arranca con guidelines, estructura de specs, y un knowledge graph que se auto-alimenta.

## Stack

| Componente | Rol |
|---|---|
| **OpenSpec** | Spec-driven development |
| **Ponytail** | Lazy senior dev mindset (YAGNI, stdlib-first, single-file) |
| **Graphify** | Knowledge graph del codebase (ahorra tokens) |
| **LiteLLM** | Proxy unificado a DeepSeek / cualquier provider |
| **AGENTS.md** | Reglas que sigue la IA al desarrollar |

## Quick Start

```bash
# Clonar + iniciar proyecto
git clone <este-repo> mi-proyecto
cd mi-proyecto
cp .env.example .env
# Editar .env con las credenciales reales
```

## Uso con Graphify

```bash
# Instalar graphify
pip install graphify

# Construir/actualizar el grafo (incremental)
graphify . --incremental

# Consultar el grafo
graphify query "relación entre módulo X y módulo Y"
```

## Estructura

```
├── AGENTS.md              ← Reglas que sigue la IA
├── CLAUDE.md              ← Claude-specific (referencia a AGENTS.md)
├── specs/                 ← Specs OpenSpec
├── .graphify.yaml         ← Configuración de graphify
├── .env.example           ← Template de variables de entorno
└── scripts/
    └── graphify-init.sh   ← Hook post-commit para actualizar grafo
```
