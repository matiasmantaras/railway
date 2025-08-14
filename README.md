# SymmetricDS en Railway - Sincronización Supabase

Este proyecto despliega SymmetricDS en Railway para sincronización en tiempo real con Supabase PostgreSQL.

## 🚀 Despliegue en Railway

### 1. Preparar el repositorio
```bash
# Clonar o copiar esta carpeta a un repositorio Git
git init
git add .
git commit -m "Initial SymmetricDS Railway setup"
git push origin main
```

### 2. Configurar en Railway
1. Ve a [railway.app](https://railway.app)
2. Crea una cuenta y nuevo proyecto
3. Conecta tu repositorio GitHub
4. Railway detectará automáticamente el Dockerfile

### 3. Configurar variables de entorno
En Railway Dashboard, agrega estas variables:

**Variables requeridas:**
```
SUPABASE_HOST=aws-0-us-east-2.pooler.supabase.com
SUPABASE_PORT=5432
SUPABASE_DB=postgres
SUPABASE_USER=postgres.swnwekychqqjmufqvkst
SUPABASE_PASSWORD=CWOhH7olQwQFPBYS
```

**Variables opcionales:**
```
RAILWAY_STATIC_URL=https://tu-app.railway.app
PORT=31415
HTTPS_PORT=31443
```

### 4. Desplegar
Railway desplegará automáticamente cuando hagas push al repositorio.

## 📋 Configuración del cliente local

Una vez que el servidor esté funcionando en Railway, configura tu cliente local:

```properties
# config_sync/local-client.properties
registration.url=https://tu-app.railway.app/sync/supabase-server
sync.url=https://tu-app.railway.app/sync/supabase-server
```

## 🔧 Estructura del proyecto

```
railway-deploy/
├── Dockerfile              # Configuración Docker
├── railway.json            # Configuración Railway
├── config/
│   ├── symmetric-server.properties  # Config SymmetricDS
│   └── log4j2.xml          # Config logging
└── scripts/
    └── start-server.sh     # Script de inicio
```

## 🌐 URLs importantes

- **Servidor**: `https://tu-app.railway.app`
- **API Sync**: `https://tu-app.railway.app/sync/supabase-server`
- **Health Check**: `https://tu-app.railway.app/health`

## 📊 Monitoreo

Railway proporciona automáticamente:
- ✅ Logs en tiempo real
- ✅ Métricas de CPU/RAM
- ✅ Health checks
- ✅ Auto-restart en caso de fallo
- ✅ 99.9% uptime

## 🔄 Actualizaciones

Para actualizar:
1. Modifica los archivos
2. Commit y push a tu repositorio
3. Railway redesplegará automáticamente

## 💰 Costos

- **Railway Hobby Plan**: $5/mes
- **Railway Pro Plan**: $20/mes (recomendado para producción)
- **Tier gratuito**: 500 horas/mes (suficiente para testing)

## 🆘 Solución de problemas

### Ver logs en Railway:
```bash
railway logs
```

### Conectar a la base de datos:
```bash
railway connect postgres
```

### Variables de entorno:
```bash
railway variables
```
