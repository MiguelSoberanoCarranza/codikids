# Agents Skills

Este directorio contiene **skills** (habilidades) que actúan como guías de referencia para desarrollo.

## Skills Disponibles

| Skill | Trigger | Descripción |
|-------|---------|-------------|
| `flutter-expert` | Flutter, Dart, widget, Riverpod, Bloc, GoRouter | Desarrollo de apps cross-platform con Flutter 3+ |
| `flutter-testing` | flutter test, widget test, integration test, mock | Testing comprehensivo en Flutter |
| `flutter-animations` | animation, hero transition, implicit/explicit animation | Animaciones en Flutter con plantillas |
| `dart-best-practices` | dart style, code review, lint | Mejores prácticas y estilo Dart |
| `frontend-design` | frontend, react, css, html, ui design | Interfaces frontend con alta calidad de diseño |
| `accessibility` | accessibility, a11y, wcag, aria | Accesibilidad web (WCAG, A11Y patterns) |
| `seo` | seo, search engine, meta tag, sitemap | Optimización para motores de búsqueda |

## Cómo Funcionan

Estos skills se activan **automáticamente** cuando trabajas con temas relacionados. El sistema detecta palabras clave en tus prompts y carga la documentación relevante como contexto.

### Activación Automática

Los hooks están configurados en `~/.claude/settings.json`. Cuando escribes algo como:

```
"Creo un widget con Riverpod para el contador"
→ Carga: flutter-expert/SKILL.md

"Necesito hacer un test de integración"
→ Carga: flutter-testing/SKILL.md

"Revisa el estilo de este código Dart"
→ Carga: dart-best-practices/SKILL.md

"Diseña una landing page moderna"
→ Carga: frontend-design/SKILL.md
```

### Uso Manual

También puedes invocar skills manualmente mencionándolos:

```
"Usa el skill flutter-expert para revisar este widget"
"Aplica las guías de accessibility para este componente"
```

## Estructura de un Skill

Cada skill contiene:
- **Metadata**: nombre, descripción, triggers, autor
- **When to Use**: cuándo activar este skill
- **Core Workflow**: flujo de trabajo paso a paso
- **Reference Guide**: enlaces a documentación detallada
- **Code Examples**: patrones correctos e incorrectos
- **Constraints**: MUST DO / MUST NOT DO
- **Troubleshooting**: problemas comunes y soluciones

## Agregar Nuevos Skills

1. Crea una carpeta en `.agents/skills/<nombre>/`
2. Agrega `SKILL.md` con la estructura estándar
3. Actualiza este README
4. Agrega el hook en `~/.claude/settings.json`

## Skills Relacionados (Externos)

Algunos skills referencian habilidades externas. Para usarlas:
- [dash_skills](https://github.com/kevmoo/dash_skills) - Skills adicionales de Dart/Flutter
- [awesome-claude-code-skills](https://github.com/AllJavi/awesome-claude-code-skills) - Lista curada de skills
