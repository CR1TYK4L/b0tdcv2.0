# Bot de Discord - Sistema de Puntos, Niveles y Tracking DayZ

## Descripción General

Bot de Discord completo con sistema de puntos, niveles, VIP, sorteos y tracking automático de horas online en DayZ. Incluye persistencia de datos en archivos JSON y servidor HTTP para health checks.

## Configuración del Usuario

**Idioma preferido:** Español

## Características Principales

### Sistema de Puntos y Niveles
- Ganancia automática de puntos por mensajes
- Ganancia de puntos por tiempo en canales de voz
- Sistema de niveles calculado automáticamente
- Asignación automática de roles por nivel
- Sistema VIP con multiplicador de puntos

### Sistema VIP
- **Configuración persistente** del rol VIP que se guarda permanentemente
- Multiplicador de puntos configurable (por defecto 2x)
- Los usuarios VIP ganan puntos multiplicados en todas las actividades
- Bonus especial en claims diarios

### Tracking de Horas DayZ
- **Detección automática mejorada** de jugadores desde mensajes de join/leave
- Extracción de nombres desde links de Discord y markdown
- Sistema robusto para manejar diferentes formatos de mensajes
- **Comando `!rankinghoras` funciona en cualquier canal**
- Muestra top 15 jugadores con más horas online
- Indicador en tiempo real de quién está online

### Sistema de Sorteos
- Creación de sorteos por administradores
- Participación usando puntos
- Sistema de participaciones múltiples
- Selección aleatoria ponderada de ganadores

### Comandos Personalizados
- Creación de comandos personalizados por administradores
- Tracking de uso de comandos
- Gestión completa (crear, editar, eliminar)

## Comandos Disponibles

### Comandos de Usuario
- `!help` / `!ayuda` / `!comandos` - Ver todos los comandos
- `!puntos` - Ver tus puntos y nivel
- `!claim` - Reclamar puntos diarios (cada 24h)
- `!top` - Ver ranking de usuarios
- `!perfil [@usuario]` - Ver perfil detallado
- `!rankinghoras` - Ver ranking de horas online en DayZ (funciona en cualquier canal)
- `!ip` - Ver información del servidor
- `!sorteo participar <puntos>` - Participar en sorteo activo
- `!sorteo ver` - Ver sorteo actual
- `!sorteo mis_participaciones` - Ver tus participaciones

### Comandos de Administración
- `!setrol <nivel> @rol` - Configurar rol por nivel
- `!verroles` - Ver roles configurados
- `!admin dar @usuario <puntos>` - Dar puntos
- `!admin quitar @usuario <puntos>` - Quitar puntos
- `!admin reset @usuario` - Reset usuario
- `!admin reset all` - Reset todos los datos
- `!admin ver_config` - Ver configuración actual
- `!admin configurar <ajuste> <valor>` - Configurar bot
- `!admin comando crear/editar/eliminar/lista` - Gestionar comandos personalizados
- `!wipe` - Borrar TODOS los datos (requiere confirmación)
- `!clear [cantidad]` - Borrar mensajes del canal
- `!sorteo crear <costo> <premio>` - Crear sorteo
- `!sorteo finalizar` - Finalizar sorteo

### Configuración del Bot
Ajustes configurables con `!admin configurar <ajuste> <valor>`:
- `puntos_mensaje` - Puntos por mensaje
- `puntos_voz` - Puntos por minuto en voz
- `multiplicador` - Multiplicador de EXP
- `prefijo` - Prefijo de comandos
- `rol_vip` o `rolVIP` - Configurar rol VIP (@rol) - **Se guarda permanentemente**
- `multiplicador_vip` - Multiplicador para usuarios VIP
- `claim_diario` - Puntos por claim diario
- `canal_joinleave` - Canal de join/leave para tracking DayZ (#canal)
- `ip` - Mensaje personalizado del servidor

## Mejoras Implementadas

### 1. Persistencia del Rol VIP ✅
- Sistema robusto de carga de configuración con validación
- Logs detallados al guardar y cargar la configuración VIP
- Mensajes de confirmación visuales al configurar el rol
- El rol VIP **se guarda permanentemente** en config.json

### 2. Comando !rankinghoras Mejorado ✅
- Funciona en **cualquier canal** del servidor
- Muestra top 15 jugadores con más horas
- Indicador 🟢 para jugadores actualmente online
- Información del canal configurado en el footer

### 3. Detección Mejorada de Jugadores ✅
Nueva función `extractPlayerName()` que detecta nombres desde:
- Links de markdown: `[Nombre](url)`
- Texto en negritas: `**Nombre**`
- Nombres antes de palabras clave (join, left, etc.)
- Búsqueda inteligente de nombres en el mensaje

### 4. Sistema de Logs Mejorado
- Logs detallados en consola para debugging
- Mensajes de confirmación al guardar archivos
- Tracking de eventos de join/leave en DayZ
- Información de configuración al iniciar el bot

## Arquitectura del Sistema

### Almacenamiento de Datos
Todos los datos se persisten en archivos JSON:
- `data.json` - Puntos y niveles de usuarios
- `claims.json` - Timestamps de claims diarios
- `vipTracking.json` - Tracking de usuarios VIP
- `horasOnline.json` - Sesiones activas y horas totales DayZ
- `sorteo.json` - Estado del sorteo activo
- `config.json` - **Configuración completa del bot (incluye rol VIP)**

### Servidor HTTP
- Puerto: 8080 (configurable con BOT_PORT env var)
- Ruta `/` - Dashboard HTML con estado del bot
- Ruta `/status` - JSON con estado y métricas
- Health check para hosting en Replit

### Cómo Ejecutar el Bot
Hay dos formas de ejecutar el bot:

**Opción 1: Script de inicio (recomendado)**
```bash
./start-bot.sh
```

**Opción 2: Directamente con Node.js**
```bash
node index.js
```

El bot incluye un servidor HTTP en el puerto 8080 que puedes visitar para ver el estado del bot en tiempo real.

### Intents de Discord
El bot requiere estos intents:
- `Guilds` - Acceso a servidores
- `GuildMessages` - Lectura de mensajes
- `MessageContent` - Contenido de mensajes
- `GuildVoiceStates` - Estados de voz
- `GuildMembers` - Miembros del servidor

## Variables de Entorno Requeridas

### TOKEN (Requerido)
Token del bot de Discord obtenido del [Discord Developer Portal](https://discord.com/developers/applications)

## Configuración Inicial

1. **Crear bot en Discord Developer Portal**
   - Activar "Message Content Intent"
   - Activar "Server Members Intent"
   - Copiar el token del bot

2. **Configurar en Replit**
   - Añadir `TOKEN` en Secrets
   - El bot se iniciará automáticamente

3. **Configurar en Discord**
   - Usar `!admin configurar rol_vip @VIP` para configurar el rol VIP
   - Usar `!admin configurar canal_joinleave #canal` para el tracking de DayZ
   - Configurar otros ajustes según necesidad

## Solución de Problemas

### El rol VIP se desconfigura
**SOLUCIONADO** ✅ El nuevo sistema guarda el rol VIP permanentemente en config.json con validación robusta.

### No detecta jugadores de DayZ
1. Verificar que el canal esté configurado: `!admin ver_config`
2. Los mensajes deben contener palabras como "joined", "left", "has joined", "has left"
3. El sistema ahora detecta nombres en varios formatos (links, negritas, texto plano)

### El comando !rankinghoras no muestra datos
1. Verificar que el canal de join/leave esté configurado
2. Los jugadores deben haber entrado y salido al menos una vez
3. El comando ahora funciona en **cualquier canal**

## Mantenimiento

### Backup de Datos
Los archivos JSON se deben respaldar regularmente:
- `data.json`
- `claims.json`
- `horasOnline.json`
- `config.json` (importante para preservar configuración VIP)

### Wipe de Datos
Usar `!wipe` + confirmación `!wipe confirmar` para borrar todos los datos del bot.

## Créditos y Versión

- **Versión:** 2.0.0
- **Motor:** Discord.js v14
- **Node.js:** 20.x
- **Mejoras:** Sistema VIP persistente, detección mejorada de jugadores DayZ, comando rankinghoras universal
