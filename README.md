# 🤖 Bot de Discord - Sistema de Puntos y Tracking DayZ

Bot completo de Discord en español con sistema de puntos, niveles, VIP, sorteos y tracking automático de horas online en DayZ.

## 🚀 Inicio Rápido

### 1. Configurar el Token de Discord
El token ya está configurado en los Secrets de Replit como `TOKEN`.

### 2. Ejecutar el Bot
```bash
./start-bot.sh
```

O directamente:
```bash
node index.js
```

### 3. Ver Estado del Bot
Abre el puerto 8080 en tu navegador para ver el dashboard del bot en tiempo real.

## ⚙️ Configuración Inicial en Discord

Una vez que el bot esté online, configúralo desde Discord:

### Configurar Rol VIP (IMPORTANTE - Ya no se desconfigura)
```
!admin configurar rol_vip @VIP
```
Esto guardará permanentemente el rol VIP en config.json.

### Configurar Canal de Tracking DayZ
```
!admin configurar canal_joinleave #tu-canal-dayz
```

### Ver Todas las Configuraciones
```
!admin ver_config
```

## 📋 Comandos Principales

### Para Usuarios
- `!help` - Ver todos los comandos
- `!puntos` - Ver tus puntos y nivel
- `!claim` - Reclamar 100 puntos diarios
- `!top` - Ver ranking de puntos
- `!rankinghoras` - Ver ranking de horas DayZ (funciona en cualquier canal)
- `!perfil [@usuario]` - Ver perfil detallado

### Para Administradores
- `!admin dar @usuario <puntos>` - Dar puntos
- `!admin quitar @usuario <puntos>` - Quitar puntos
- `!admin configurar <ajuste> <valor>` - Configurar bot
- `!admin ver_config` - Ver configuración actual
- `!setrol <nivel> @rol` - Asignar rol por nivel
- `!sorteo crear <costo> <premio>` - Crear sorteo
- `!wipe` - Borrar todos los datos (requiere confirmación)

## ✨ Mejoras Implementadas

### ✅ Sistema VIP Persistente
- **SOLUCIONADO**: El rol VIP ahora se guarda permanentemente en config.json
- Los usuarios VIP ganan 2x más puntos (configurable)
- Sistema robusto con logs de confirmación

### ✅ Comando !rankinghoras Universal
- **SOLUCIONADO**: Ahora funciona en cualquier canal del servidor
- Muestra top 15 jugadores con más horas
- Indicador 🟢 para jugadores online actualmente

### ✅ Detección Mejorada de Jugadores DayZ
- **SOLUCIONADO**: Nueva función extractPlayerName() que detecta:
  - Links de markdown: `[Nombre](url)`
  - Texto en negritas: `**Nombre**`
  - Nombres antes de palabras clave (join, left, etc.)
  - Búsqueda inteligente en múltiples formatos

## 📁 Archivos de Datos

Todos los datos se guardan automáticamente en archivos JSON:
- `data.json` - Puntos y niveles
- `claims.json` - Claims diarios (cooldown 24h)
- `horasOnline.json` - Tracking de horas DayZ
- `vipTracking.json` - Usuarios VIP
- `sorteo.json` - Sorteo activo
- `config.json` - **Configuración completa (incluye rol VIP persistente)**

## 🔧 Configuraciones Disponibles

Usa `!admin configurar <ajuste> <valor>`:
- `rol_vip @rol` - Configurar rol VIP (se guarda permanentemente)
- `multiplicador_vip <número>` - Multiplicador de puntos VIP (default: 2)
- `canal_joinleave #canal` - Canal para tracking DayZ
- `puntos_mensaje <número>` - Puntos por mensaje
- `puntos_voz <número>` - Puntos por minuto en voz
- `claim_diario <número>` - Puntos por claim diario
- `ip <texto>` - Mensaje personalizado del servidor

## 🐛 Solución de Problemas

### El rol VIP se desconfigura
✅ **YA ESTÁ SOLUCIONADO** - El nuevo sistema guarda el rol VIP permanentemente.

### No detecta jugadores de DayZ
1. Configura el canal: `!admin configurar canal_joinleave #tu-canal`
2. Verifica que los mensajes contengan palabras como "joined", "left", "has joined", "has left"
3. El sistema ahora detecta nombres en múltiples formatos

### El comando !rankinghoras no muestra datos
1. Los jugadores deben haber entrado y salido al menos una vez
2. El comando ahora funciona en **cualquier canal**

## 📚 Documentación Completa

Ver `replit.md` para documentación técnica completa.

## 🎯 Estado Actual

- ✅ Bot conectado y funcional
- ✅ Sistema VIP con persistencia permanente
- ✅ Comando !rankinghoras universal
- ✅ Detección mejorada de jugadores DayZ
- ✅ Todos los comandos en español
- ✅ Servidor HTTP en puerto 8080
- ✅ Archivos de datos persistentes

---

**Versión:** 2.0.0 | **Motor:** Discord.js v14 | **Node.js:** 20.x
