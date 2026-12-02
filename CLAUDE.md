# Pasaporte La Burbuja — instrucciones del proyecto

Resumen completo y vivo: doc «Pasaporte La Burbuja · Resumen de traspaso para programador»
(https://claude.ai/artifact/BCduS3QkgaCnZn63tQs9P5). Si algo aquí choca con ese doc, manda el más reciente.

## Qué es
- **La Burbuja**: sala de conciertos + bar (y terraza/cafetería) en Tui. La lleva Felipe.
- **Pasaporte La Burbuja**: PWA de fidelización. Cupón de 10 sellos (1 por concierto), premios en casillas 3/5/7/10, puntos, juegos, ranking («La cola»), conciertos con descuento y panel de gestión para el dueño.
- Responsable: Javi. Óscar lleva la app del quiz.

## Reglas de trabajo (obligatorias)
1. **Seguridad**: nunca pedir ni aceptar en el chat contraseñas, la clave `service_role` ni la contraseña de la BD.
2. **Decisiones** de formato, enfoque, orden, nombres o interpretación: decide tú sin preguntar y di brevemente qué decidiste al inicio del resultado.
3. **Preguntar antes (y avisar al móvil)** solo para lo irreversible: enviar emails/mensajes en nombre de Javi, borrar archivos o datos, pagos, publicar de cara al público. **Pasar algo a `main` = publicar → pedir OK.**
4. **Avisos**: notificación al móvil al terminar una tarea o al necesitar algo, en una línea.
5. **Con Javi**: de tú, directo, corto, centrado en la solución, sin explicar pasos técnicos salvo que lo pida. No darle la razón porque sí: opinar con pros/contras y proponer alternativa.
6. Cambios grandes en **rama aparte**; no se publican hasta que Javi lo diga.
7. **Probar siempre** (hay +530 comprobaciones automáticas y pruebas SQL en Postgres real; mantener esa práctica).

## Infraestructura
| Pieza | Dato |
|---|---|
| Web cliente | https://hashtag5a.github.io/pasaporte-la-burbuja/ |
| Gestión | https://hashtag5a.github.io/pasaporte-la-burbuja/?propietario |
| Publicación | GitHub Pages desde `main` |
| Backend | Supabase `nebbbnqemzzaogonnuyz` («LA BURBUJA», eu-west-3). Conexión en `config.js` (solo esas dos líneas) |
| Archivos app | `index.html` + `config.js` + manifiestos + `sw.js` + 4 iconos (+ `politica-privacidad.pdf` cuando exista) |
| BD | `supabase_setup.sql` idempotente (se puede ejecutar entero varias veces sin borrar datos) |
| Almacenamiento | bucket `assets` (imágenes, MP3 ≤ 5 MB, JSON de config en `assets/games/`) |
| Última versión publicada | 2026.11.29-b (portada con QUIZ + interruptores ENCENDER / APAGAR), publicada el 29-nov |

`sw.js` pide siempre la página al servidor.

**Interruptores (ENCENDER / APAGAR en el panel)**: `settings.features` (jsonb; clave ausente = encendida) con `coupon`, `games`, `queue`, `concerts`; RPC `set_features` (solo propietario). Portada y botón QUIZ siempre visibles. **Desde el 29-nov: cupón, juegos y cola APAGADOS** para el quiz del 4-dic.

**Ramas**
- `main` → publicado.
- `lanzamiento-quiz` → lo publicado el 29-nov (ya en `main`).
- `diseno-backstage` → diseño Backstage + avatares + `disenos/` (imágenes ChatGPT con prompt) + `_preparacion/` (scripts y SQL).
- `portada-concierto-quiz` → 2026.11.26-a (portada con cartel del día + botón QUIZ). **Ya unida en `diseno-backstage` (2026.11.29-a)**; esta rama queda obsoleta.
- `quiz-maqueta` → `maquetas/quiz.html` (maqueta, no es la app).
- `prueba-permiso` → resto de prueba, borrar (lo hace Javi).

**Conector Supabase**: reconectado el 29-nov; ve el proyecto LA BURBUJA (`nebbbnqemzzaogonnuyz`).

## Diseño
- **Paleta**: negro noche `#0b0a09` (halo cálido dorado arriba), oro `#c7a84d`, oro claro `#f6e7b0`, oro sombra `#7d5f17`, marfil `#fffdf8` (tarjetas), tinta `#1d1606`.
- **Acabado**: botones 3D tipo lingote de oro (canto inferior oscuro ~6 px, brillo arriba, sombra, se hunden al pulsar); secundarios marfil 3D con borde dorado; terciarios negros con borde dorado. Tarjetas marfil con canto dorado y textura de papel; sellos en relieve/lacre; títulos tipo cartel (condensada, mayúsculas; Backstage usa Oswald). Ambiente: noche, escenario, focos, vinilo, ticket, backstage. Estilos en `theme_css.py`.
- **Personajes y fondos**: papel recortado 2D (cabezas redondas, ojos ovalados juntos, colores planos, textura cartulina). **Personajes originales, nunca de ninguna serie.** Con foto real: conservar ropa, colores, gafas y barba; parecido ~70 %. Fachadas: geometría sencilla, conservando puertas y rótulo. **La foto de ayuda no se guarda.**
- **Selector de estilo**: DISEÑO → «ESTILO DE LA APP»: CLÁSICO (por defecto) / BACKSTAGE, sin perder personajes. Se guarda en `assets/games/app-theme.json`.

**Diseños elegidos (29-nov)** — imágenes en `disenos/` de `diseno-backstage`; galería https://claude.ai/artifact/Meqwv1czhjWS3BVnkMyrdY
| Apartado | Elegido |
|---|---|
| Estilo base | Opción 2 «Moderno y dinámico» (negro, oro brillante, burbujas 3D) |
| Hoja de estilo | `hoja-de-estilo-v2-chatgpt` |
| Cupón | `cupon-chatgpt` |
| Sello Sorpresa | `sello-sorpresa-chatgpt` |
| Tap the Beat | `tap-the-beat-chatgpt` |
| Escape Room / Tesoro | `escape-room-halloween-chatgpt` |
| Menú propietario | `menu-propietario-v2-chatgpt` |
| Barman Exprés | `barman-expres-v4-chatgpt` (aplicado; Javi lo confirmará, 2-dic) |
| La cola | Sin elegir (única propuesta `la-cola-chatgpt`) |

Combinación propuesta (pendiente de objeción): fondo negro con burbujas/destellos de la opción 2 + pantallas Backstage (tarjetas marfil, muñecos) encima.

Escena Barman aprobada: café-bar con el jugador tras la barra, cabina telefónica roja, escenario al fondo, pórtico metálico negro con columnas finas en los bordes que no tapen caras, copas colgadas sobre los clientes, grifos de pie sobre la barra (solo el derecho con chapa amarilla), vidas = cañas.

## Publicado (main)
- **Cupones**: 10 casillas, sellado por QR, renovación (número-n), canje en 3/5/7/10, eliminar. Numeración sin ceros; el primero es el 0.
- **Varios propietarios** (invitación por email en «Propietarios y cuenta»).
- **Copia de seguridad** JSON completo + CSV, restauración en base vacía (Ajustes).
- **PWA** instalable (cliente y gestión), probada en Android.
- **Protección de datos**: casilla bajo ENVIAR CÓDIGO; tabla `consents`; `POLICY_VERSION='1'`; hoy `CONSENT_REQUIRED=false`.
- **Juegos con sello**: Búsqueda del Tesoro (3–10 QRs), Tesoro Interactivo (huecos por letra, validado en servidor, sin límite de intentos, ignora mayúsculas/acentos/signos, ñ=n), Sello Sorpresa (rasca y gana con el primer sello). Una tarjeta por cupón y juego; regalos fijos o aleatorios con unidades + consolación; no editables (solo detener; eliminar si no hay tarjetas); premios sin entregar → «Caducado». **Las respuestas nunca llegan al móvil.**
- **MIS PREMIOS**: fecha, premio, juego, estado.
- **Juegos fuera de concierto** (aviso «¡Hay un juego para ti!» JUGAR / AHORA NO): Puzle del cartel (3×3/4×4/5×5), Memory (4–10 parejas), Tap the Beat (MP3 propio con detección de golpes o batería generada), Barman Exprés (3 vidas, 3–6 bebidas, hasta 3 ofertas, 1/2/3 min o sin límite). Tiempos mínimos y antitrampas en servidor.
- **Clasificaciones** (Beat y Barman): top 10 + posición propia, nombre «Ana G.» o «Pasaporte nº X» (nunca el email), premios por puesto (caducan a 30 días), el dueño puede QUITAR/DEVOLVER puntuaciones.
- **Puntos**: se convierten solos en sellos (100 por defecto), no caducan; un sello por puntos no cuenta como visita ni activa juegos con sello.
- **Conciertos**: artista, fecha, cartel obligatorio, precio y descuento opcionales. Casillas vacías muestran carteles por fecha → cartel grande + «COMPRAR AHORA ENTRADA · DESCUENTO DE 3 €». Sin pasarela: «estará disponible muy pronto».
- **Personajes y fondo de barra** (habituales, personal, músicos; interruptor Sale/No sale).
- **La cola**: fachada (propia o por defecto), cordón y top 10. Puntos = juegos + 300 por sello.
- **Tesoro con objetos 3D** (Halloween, Three.js r128, respaldo emoji).
- **Modo evento**: el cliente entra solo con email y juega sin sello.
- **Escape Room de Halloween**: 6 minijuegos + cofre.

## Preparado sin publicar
- **Backstage** (`diseno-backstage`): selector Clásico/Backstage, camarero en Barman, banda en Tap the Beat. Falta probar subida de `app-theme.json` al bucket (si falla, campo en `settings`). Aún sin los diseños del 29-nov.
- **Avatares** (2026.11.11-a, misma rama): «🎨 CREA TU AVATAR», solo opciones cerradas (piel, peinado, pelo, barba, gafas, gorros, ropa incl. jersey y tirantes, expresión, AL AZAR). Tabla `avatars` por email, limpieza en servidor (`avatar_clean`), salen en Barman y La cola; en la copia (`restore_avatars`). **Falta ejecutar `_preparacion/avatares.sql`.**
- **Portada concierto + QUIZ** (2026.11.26-a, `portada-concierto-quiz`): día de concierto desde 00:00 Madrid «HOY HAY CONCIERTO» con cartel en vez de la cola; día de quiz botón «🧠 QUIZ HOY · empieza a las 21:30» → «QUIZ EN MARCHA». Gestión en JUEGOS → «QUIZ · DÍAS Y HORA DE INICIO», en `assets/games/quiz-days.json`. Falta probar subida (si falla, tabla `quiz_days`).
- Publicar = pasar `index.html` de la rama a `main` **con OK de Javi**.

## QUIZ (en diseño)
Quiz presencial con liga por equipos; lo organiza Felipe y lo lleva Óscar con su app (dio permiso de acceso). Maqueta: https://claude.ai/artifact/Ern7Rjx3TAqEPTU71xhMv9
- **Objetivo**: captar emails sin forzar. Alta normal (QR → email → código). Casilla de novedades **sin marcar** (RGPD).
- **Pantallas**: portada solo con pasaporte + botón QUIZ el día de jornada; QUIZ fijo en Juegos. Centro: entrar, clasificación (Esta noche / Liga), mi equipo, calendario, mis jornadas.
- **Equipos**: el creador es administrador y capitán inicial; nombre igual que en el quiz; entrar/cambiar con OK del admin; capitán por votos tocando avatares (empate → sigue el actual); **solo el capitán responde**; el resto ve clasificaciones y, si Felipe lo activa, preguntas cerradas. Escudo con opciones cerradas + avatar.
- **Bonus de asistencia**: +1 por miembro con «Estoy aquí» desde el 2.º, tope 4 (1→0, 2→+1, 3→+2, 4→+3, 5+→+4). Pequeño frente a ~30-40 de aciertos.
- **Antitrampas**: móvil del capitán solo A/B/C/D y cuenta atrás; salir con pregunta abierta = no puntúa + aviso a Felipe; avisos de respuestas muy rápidas; preguntas de audio/foto/de la noche; opcional bonus por cesta de móviles. Resto a la buena fe.
- **Gestión de Felipe**: interruptor «El equipo ve las preguntas», avisos de trampa, calendario, equipos, resultados, ajustes (segundos por pregunta, tope bonus, castigo, premio, enlace app del quiz).

## Descartado (no volver a proponer)
- QUIZ: chat de equipo y enlace a WhatsApp; bonus sin tope; bonus por % de asistencia; sellos/puntos personales como incentivo; bloqueo técnico contra IA.
- Avatares: texto libre, fotos y color libre.
- Diseños: Barman v1/v2/v3; menú propietario v1; hojas de estilo v1a/v1b; estilos base 1 (Elegancia clásica) y 3 (Premium 3D).
- Cookies: no se usan (solo almacenamiento estrictamente necesario).
- Subidas manuales de SQL/archivos: automatizar por conectores mientras funcionen.

## Otros documentos
- `politica-privacidad-BORRADOR.pdf` (generador `build_politica.py`, datos en el diccionario `R`). Bloqueada por faltar datos del responsable.
- `pasaporte-documentacion-completa.pdf` (18 págs., base para replicar en otras empresas).
- `resumen-programa-fidelizacion.pdf` (1 pág., comercial, sin marca).
- Membresía de pago: niveles Fan ~5 €, Socio ~10-12 €, Backstage ~20-25 €.
- Merchandising (doc «La Burbuja · Merchandising»): adorno para cordones elegido (5×3,1 cm, STL/3MF; riesgo de trazos ~0,6-0,7 mm sin verificar).

## Pendientes (por prioridad)
**Bloqueos**
1. ~~Reconectar Supabase~~ (hecho 29-nov).
2. Datos del responsable para la política (razón social, NIF/CIF, domicilio, email) → Javi a Felipe. Luego: regenerar PDF, subirlo, `CONSENT_REQUIRED=true`, decidir sesiones previas sin aceptación; añadir avatares, equipos, clasificación y consentimiento de marketing. Recomendado revisión por gestoría/abogado.
3. Óscar: enlace de su app, usuario de prueba, API (o enlace con nombre del equipo), exportación de resultados, si puede mostrar solo opciones con tiempo límite.
4. Felipe y Óscar: opinión sobre maqueta y bonus; fechas de jornadas y premio de la liga.

**Diseño**
5. Barman confirmado (ChatGPT v4). Falta elegir/pedir La cola.
6. Diseños elegidos aplicados en `diseno-backstage` (2026.12.02-a): estilo v2, cupón, Barman v4, Tap the Beat, Escape Room, Sello Sorpresa (lámina de oro rascada) y menú del propietario v2 (marquesina, datos del día, ESCANEAR Y SELLAR, baldosas con iconos dorados, «Juego en marcha»). Javi dijo el 2-dic que aún confirmará Barman y elegirá La cola. **Falta ejecutar `_preparacion/owner_stats.sql` en Supabase** (sin él, los datos del menú salen «–» y no aparece «Juego en marcha»).
7. Portada concierto/QUIZ publicada (29-nov). Falta publicar Backstage + diseño v2 + avatares (`diseno-backstage`, ya incluye los interruptores) cuando Javi lo apruebe.
7b. Para el 4-dic: enlace de la app de Óscar y día/hora en JUEGOS → «QUIZ · DÍAS Y HORA DE INICIO» (primera prueba real de `quiz-days.json`).

**BD y pruebas**
8. Ejecutar `_preparacion/avatares.sql`.
9. Probar en servidor real la subida de `app-theme.json` y `quiz-days.json`.
10. Limpiar datos de prueba y reiniciar numeración a 0 (stamps, coupons, audit_log, consents, games + `alter sequence public.coupon_number_seq restart with 0;`). **Irreversible → OK de Javi.** Después, primera copia de seguridad.
11. Probar en móviles reales (laberinto y arañas del escape room, sonido de Tap the Beat en iPhone) e instalación en iPhone.

**Futuro**
12. QUIZ completo: tablas (equipos, miembros, solicitudes, votos, jornadas, asistencia, respuestas) y pantallas reales.
13. Pasarela de pago (Stripe recomendado; Redsys alternativa): cobro, confirmación, entrada, lista de ventas, `tickets_enabled`, actualizar política.
14. Botón para no salir en clasificaciones (pendiente de decidir).
15. Antes del lanzamiento: dominio propio y correo distinto de Gmail (cambiarlo después obliga a reinstalar la app y reimprimir QRs).
16. Membresía: falta saber cuánto tiempo al mes puede dedicarle Felipe.
17. Juego E: por definir (opcional).

**Limpieza (Javi)**
18. Borrar la rama `prueba-permiso`.
19. Limpiar Descargas del PC (`lb-*.png`, `.tmp`, `lb-opciones-diseno-chatgpt.png`).
