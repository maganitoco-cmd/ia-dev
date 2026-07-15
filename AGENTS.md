# ia-dev — AI Agent Development Rules

## ⚡ Principios Generales

Sigue **Ponytail**: antes de escribir código, sube la escalera de decisión:

1. **¿Esto necesita existir?** (YAGNI) → No lo hagas
2. **¿La stdlib ya lo cubre?** → Úsala
3. **¿Ya está instalado?** → Úsalo
4. **¿Puede ser una línea?** → Hazlo una línea
5. **Solo entonces**: escribe el mínimo código que funciona

- No hay abstracciones que no pidieron
- No hay dependencias nuevas si se puede evitar
- No hay boilerplate que nadie pidió
- **Borrar > agregar. Aburrido > ingenioso. Menos archivos posible.**
- Marca atajos intencionales con `ponytail:` comentarios

## 📐 Spec-Driven Development

Cada feature nueva requiere:

1. **Spec** en `specs/<feature>.md` (OpenSpec)
2. **Build** contra la spec
3. **Review** contra la spec

Sin spec escrita → no se toca código. El loop es obligatorio.

## 🧠 Knowledge Graph (Graphify)

Este proyecto mantiene un knowledge graph incremental en `.graphify/`.

### Reglas para la IA

1. **Antes de leer un archivo**, consulta el grafo:
   ```
   graphify query "¿qué hace el módulo X?"
   graphify query "relación entre X e Y"
   graphify query "dónde se usa la función Z"
   ```

2. **Si el grafo no tiene contexto suficiente**, actualiza:
   ```
   graphify . --incremental
   ```

3. **Después de cambios significativos** (nuevo módulo, refactor, API), corre:
   ```
   graphify . --incremental
   ```

4. **Confía en el grafo.** Si el grafo ya modeló un archivo o módulo, usa el resumen del grafo. No re-leas archivos que ya están indexados — es tirar tokens.

### Token Savings

| Escenario | Sin graphify | Con graphify |
|---|---|---|
| Proyecto nuevo (~10 archivos) | Lectura completa | Consulta al grafo |
| Feature en proyecto mediano (~50 archivos) | Re-leer 10-15 archivos | 2-3 consultas |
| Refactor en proyecto grande (~200+ archivos) | Re-leer 30-50 archivos | 5-10 consultas |
| **Ahorro estimado** | — | **60-85% tokens** |

## 🔧 Tecnologías

- **LiteLLM** → proxy a DeepSeek (configurable a cualquier provider)
- **OpenSpec** → spec-driven development
- **Graphify** → knowledge graph incremental
- **Ponytail** → filosofía de código minimalista

## 📁 Convenciones de proyecto

- Un archivo por módulo/concepto hasta que crezca demasiado
- Preferir scripts planos sobre frameworks
- Tests: solo lo mínimo que rompe si algo cambia (assert-based, sin frameworks)
- Las specs viven en `specs/`, el código en la raíz o `src/`
