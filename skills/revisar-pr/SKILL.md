---
name: revisar-pr
description: Revisión local del diff de una rama contra su base, con una pasada de seguridad siempre. No publica nada en el PR. Usar antes de pedir revisión humana cuando el proyecto no tiene reviewer propio o no se puede publicar en el PR, y "revisar-pr seguridad" para sumar solo la pasada de seguridad a otro reviewer (pr-circuit, mr-reviewer). También cuando el usuario pida "revisá el PR", "revisá la rama" o "buscá vulnerabilidades".
---

# Revisar un PR (local)

Revisa el diff de la rama actual contra su base y reporta hallazgos. **No publica en el PR, no
aprueba y no mergea.** Si el proyecto prohíbe responder en el PR, menos todavía.

Con el argumento `seguridad`, hacé solo los pasos 1 y 4.

## 1. Qué se revisa

- Base: la rama destino del PR. Si no se sabe, la rama principal del repo
  (`git symbolic-ref --short refs/remotes/origin/HEAD`). `git fetch` antes.
- `git diff <base>...HEAD` y `git log <base>..HEAD --oneline`.
- En un monorepo o varios repos, cada repo por separado.

## 2. Contexto del proyecto

Leé antes de opinar: el `CLAUDE.md` del repo y del proyecto, las reglas de `.claude/rules/` que
apliquen a los archivos tocados, las convenciones (`docs/`), y si existe, el checklist de
revisiones anteriores del proyecto. Leé el ticket: el PR tiene que cumplir sus criterios.

## 3. Correctitud y alcance

- Hace lo que pide el ticket, y nada que no pida.
- Bugs: casos borde, errores sin manejar, concurrencia, nulos, zonas horarias, rendimiento obvio.
- Tests: cubren el cambio; corren (si es razonable, correlos con el comando del proyecto).
- Docs: las que describen lo que cambió están actualizadas en el mismo PR.
- Convenciones del repo: nombres, estructura, idioma de comentarios, formato del PR.

## 4. Seguridad (siempre)

1. Secretos en todo el rango, no solo en el último commit:
   `gitleaks git --log-opts="<base>..HEAD" --redact --no-banner .`
2. El skill integrado `security-review` sobre los cambios pendientes de la rama, si está disponible.
3. Además, sobre el diff:
   - Entradas sin validar: inyección SQL o de comandos, path traversal, XSS, deserialización.
   - Autenticación y autorización: endpoints nuevos sin control, permisos más amplios de lo necesario.
   - Datos sensibles en logs, errores, URLs o respuestas.
   - Configuración insegura: CORS abierto, TLS apagado, modos debug, credenciales por defecto.
   - Dependencias nuevas o actualizadas: versión fija y sin vulnerabilidades conocidas
     (`npm audit`, `pip-audit`, `composer audit`, `flutter pub outdated` según el stack).
   - CI/CD: tokens con más alcance del necesario, secretos impresos, acciones de terceros sin fijar.

## 5. Reporte

Por severidad, cada hallazgo con archivo y línea, el problema en una oración y el arreglo propuesto:

- **Bloqueante:** bug, vulnerabilidad o secreto. No se pide revisión hasta arreglarlo.
- **Importante:** debería arreglarse en este PR.
- **Menor:** mejora opcional.

Si no hay hallazgos, decilo en una línea. Arreglá lo bloqueante e importante que esté dentro del
alcance del ticket, decí qué cambiaste y volvé a correr la revisión sobre lo nuevo. Si un hallazgo
cambia el comportamiento pedido, preguntá antes.
