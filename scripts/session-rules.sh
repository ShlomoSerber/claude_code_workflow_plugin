#!/usr/bin/env bash
# SessionStart hook of the workflow plugin. Prints the team's working rules so
# they are in context in every session of a project that enables the plugin,
# including after /clear and compaction.
cat <<'EOF'
Reglas de trabajo del equipo (plugin workflow). Valen para todo el trabajo en este proyecto.
Si el CLAUDE.md o los skills del proyecto definen algo más específico (formato de PR, reviewer,
flujo de tareas, dónde se documenta), gana lo del proyecto. Estas reglas cubren lo que falte.

1. Ticket primero. Todo trabajo tiene un ticket en el documentador del proyecto. Antes de
   cambiar algo, buscalo; si no existe, crealo asignado al usuario (whoami) y avisá cuál es.
   Toda tarea va siempre en un sprint activo, nunca en el backlog: si no, no aparece en el
   tablero. Puede haber varios activos y get_active_sprint devuelve uno solo: elegí con
   list_sprints el que corresponde al trabajo y, si ninguno encaja, preguntá. Si el ticket
   original vive en otro sistema (Jira, GitLab, el tablero del cliente), el del documentador
   es una copia con título, descripción y link al original, y sigue sus estados.
2. Estado al día mientras trabajás, no al final, y sin que te lo pidan: In Progress al
   empezar (también una investigación); un comentario en cada avance, hallazgo o decisión;
   PR review al abrir el PR; Blocked solo con un bloqueo real de terceros ("verificar X" no
   es un bloqueo); Done al terminar (y deployar, si aplica). Formato: skill workflow:documentar-tarea.
3. Todo cambio entra por PR o MR, en una rama de la tarea. Descripción con el formato del
   proyecto o, si no tiene, el skill workflow:escribir-pr.
4. Antes de pedir revisión humana, corré el reviewer del proyecto sin preguntar: es parte de
   abrir el PR. pr-circuit en los repos de GitHub donde se usa; mr-reviewer en Banorte; si no
   hay ninguno o no se puede publicar en el PR, workflow:revisar-pr. Siempre con una pasada de
   seguridad: workflow:revisar-pr la hace, y con otros reviewers se corre "workflow:revisar-pr seguridad".
5. Cada tarea tiene un spec o ADR que la respalda, y un manual de uso (texto y video con el
   skill creador-videos) cuando el cambio se ve. Dónde va cada cosa lo dice el CLAUDE.md del
   proyecto. Si no lo dice, preguntá una vez con una opción recomendada y proponé dejarlo escrito ahí.
6. Secretos nunca en un commit, PR, ticket, comentario ni log. El hook global de gitleaks
   bloquea los commits con secretos: no lo saltees con --no-verify, sacá el secreto. Si ves en
   el proyecto tickets de seguridad sin asignar del agente semanal, avisale al usuario.
7. El usuario carga el timetracker a mano. El resumen del día sale con /timetracker.
EOF
exit 0
