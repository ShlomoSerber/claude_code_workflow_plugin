---
name: documentar-tarea
description: Formato de las tareas del documentador del equipo, para que se lean igual en todos los proyectos. Cómo se escribe la descripción de una tarea nueva o de la copia de un ticket externo, cada comentario de avance, el paso a PR review, un bloqueo y el cierre, y cuándo se cambia el estado. Usar al crear una tarea o subtarea, al comentar un avance, al bloquear o al cerrar una tarea, y cuando el usuario pida "documentá la tarea", "dejá un comentario" o "cerrá la tarea".
---

# Documentar una tarea

Las tareas las leen personas que no estuvieron en la sesión: el líder, el cliente, quien
retome mañana. Tienen que entenderse sin abrir el código ni el chat.

Si el proyecto tiene su propio formato (su `CLAUDE.md` o sus skills de tareas), usá ese.

## Estilo

- Conciso pero completo: lo necesario para entender qué pasó y qué falta, nada más.
- Oraciones cortas, voz activa, en el idioma del proyecto. Sin relleno ni frases de cortesía.
- Hechos y evidencia, no narración del proceso. "El job falla en el paso 5 por X (corrida #42)",
  no "estuve mirando y parece que...".
- Links a lo que se nombra: PR, corrida, documento, ticket original, video.
- Nunca secretos, contraseñas, tokens ni datos personales.
- Siempre con `user_id` del usuario en los comentarios cuando la API lo pide.

## Crear la tarea

Antes de crear, buscá si ya existe (`list_tasks` con `search`). Asignala al usuario (`whoami`).

Ponela siempre en un sprint activo, nunca en el backlog: el tablero solo muestra los sprints
activos. Un proyecto puede tener varios activos y `get_active_sprint` devuelve uno solo, que puede
ser viejo. Mirá `list_sprints` y elegí entre los activos el que corresponde al trabajo: el de la
tarea padre o de las tareas relacionadas, o el sprint vigente por fechas. Si no hay ninguno activo
que encaje, preguntale al usuario en cuál va. Lo mismo al mover una tarea o cambiarla de proyecto:
`update_task` con `project_id` y sin `sprint_id` la manda al backlog.

**Título:** qué se logra, en una línea. "Los builds de QA suben a TestFlight", no "TestFlight".

**Descripción:**

```markdown
## Contexto
Por qué existe la tarea: el problema o el pedido, y quién lo pidió.

## Objetivo
Qué tiene que ser cierto cuando esté terminada.

## Alcance
- Qué entra.
- Qué no entra (si hay dudas razonables).

## Criterios de aceptación
- [ ] Cada uno verificable por otra persona.

## Referencias
- Ticket original, documentos, diseños, hilos.
```

**Copia de un ticket externo** (Jira, GitLab, tablero del cliente): el título es el del original
con su clave (`RPMX-123 · Título original`). La descripción empieza con el link al original y
copia su descripción tal cual. Debajo, si hace falta, las mismas secciones de arriba con lo que
agregue el equipo. La copia sigue los estados del original.

Una tarea grande se parte en subtareas (`create_subtasks`), cada una con su título y criterios.

## Estados

| Momento | Estado | Comentario |
|---|---|---|
| Se empieza, también una investigación | In Progress | Opcional: el plan en dos o tres líneas |
| Avance, hallazgo o decisión | (igual) | Sí, en el momento |
| Se abre el PR o MR | PR review | Sí: link al PR y qué se revisó |
| Bloqueo real de terceros | Blocked | Sí: qué se espera, de quién |
| Terminada (y deployada, si aplica) | Done | Sí: el cierre |

"Verificar X" no es un bloqueo: es algo que se verifica primero. El estado se cambia en el mismo
momento en que pasa, no todo junto al final.

## Comentario de avance

```markdown
**Avance:** qué se hizo o se descubrió, en una o dos oraciones.
**Evidencia:** link a la corrida, el commit, la captura o el resultado medido.
**Sigue:** el próximo paso.
```

Una decisión lleva también el motivo y las opciones que se descartaron, en una línea cada una.

## Bloqueo

```markdown
**Bloqueado por:** qué falta, de quién depende y desde cuándo.
**Qué se necesita:** el pedido concreto.
**Mientras tanto:** lo que se puede avanzar, o "nada".
```

## Cierre

```markdown
**Entregado:** qué cambió, en dos o tres oraciones.
**PR:** link(s).
**Cómo se verificó:** pruebas, corridas, evidencia.
**Spec / ADR:** link o ruta.
**Manual de uso:** link al texto y al video (si el cambio se ve).
**Quedó afuera:** lo que no se hizo, con el ticket nuevo si se creó.
```

Lo que queda afuera se escribe: un hueco escrito se convierte en tarea, uno sin escribir se pierde.
