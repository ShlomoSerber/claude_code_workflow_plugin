---
name: escribir-pr
description: Título y descripción de un PR o MR con el formato del equipo (qué hace, por qué, cómo probarlo, pruebas, pendiente). Usar al abrir un PR o MR, al pasarle al usuario el texto de uno, o cuando pida "armá la descripción del PR". Si el proyecto tiene su propio formato o template de PR, ese gana.
---

# Escribir un PR

## Primero, el formato del proyecto

Buscá, en este orden, y si alguno existe usalo en lugar del de abajo:

1. Lo que diga el `CLAUDE.md` del proyecto o del repo sobre PRs o MRs.
2. El template del repo: `.github/pull_request_template.md`, `.github/PULL_REQUEST_TEMPLATE/`,
   `.gitlab/merge_request_templates/`, `docs/pull_request_template.md`.
3. Si no hay nada, el formato de abajo.

## Título

Qué cambia, en una línea, con el ticket si el proyecto lo usa en el título. Si el repo exige un
formato (conventional commits, `Task | TICKET | ...`), seguilo.

## Descripción

```markdown
## Qué hace
Una o dos oraciones con el cambio, vistas desde quien lo usa o lo mantiene.

## Por qué
El problema o el pedido. Link al ticket.

## Cómo probarlo
1. Pasos concretos para que otra persona lo vea funcionando: entorno, usuario, qué hacer, qué se espera.

## Pruebas
- Tests que se agregaron o corrieron, y su resultado.
- Pruebas manuales o corridas, con link. Video del manual o de la evidencia, si hay.

## Pendiente
Lo que no entra en este PR y dónde quedó (ticket). "Nada" si no hay.
```

## Reglas

- Corto. Sin historial del proceso ni pasos de implementación: eso va en los commits y en el ticket.
- Cada sección dice algo verificable. Nada de "se probó" sin decir cómo.
- Dependencias entre PRs explícitas: cuál va primero y si es requisito para compilar.
- Nunca secretos, tokens ni datos personales.
- Sin menciones a herramientas de IA si el proyecto lo prohíbe.
