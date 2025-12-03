# 📘 GUÍA COMPLETA DE DESPLIEGUE - Sistema de Gestión de Aulas

## 🎯 Objetivo
Subir el sistema completo a hosting gratuito con base de datos MySQL que se actualice en tiempo real.

---

## 🏆 OPCIÓN RECOMENDADA (MÁS FÁCIL Y RÁPIDA)

### **Railway.app** - Todo en un solo lugar
✅ Backend Node.js + Frontend + MySQL
✅ Actualizaciones en tiempo real
✅ SSL automático (HTTPS)
✅ Fácil de configurar

---

## 📋 PREPARACIÓN DEL PROYECTO (ANTES DE SUBIR)

### 1. Actualizar configuración del backend

Abre `backend/server.js` y agrega esta configuración de CORS:

\`\`\`javascript
// Configuración de CORS para producción
app.use(cors({
  origin: process.env.FRONTEND_URL || '*',
  credentials: true
}));
\`\`\`

### 2. Crear archivo `.gitignore` en la raíz del proyecto

\`\`\`
node_modules/
.env
*.log
.DS_Store
\`\`\`

### 3. Preparar el frontend para producción

Abre `frontend/js/login.js` y TODAS las demás páginas JS, y cambia:

\`\`\`javascript
// CAMBIAR ESTO:
const API_URL = 'http://localhost:3000/api';

// POR ESTO:
const API_URL = window.location.hostname === 'localhost' 
  ? 'http://localhost:3000/api' 
  : 'TU_URL_DE_BACKEND_AQUI/api';
\`\`\`

**NOTA:** Reemplazarás `TU_URL_DE_BACKEND_AQUI` después del despliegue.

---

## 🚀 OPCIÓN 1: RAILWAY (RECOMENDADA)

### Paso 1: Crear cuenta en Railway
1. Ve a https://railway.app
2. Haz clic en "Start a New Project"
3. Inicia sesión con GitHub

### Paso 2: Subir el proyecto a GitHub

#### A. Crear repositorio en GitHub
1. Ve a https://github.com/new
2. Nombre: `sistema-gestion-aulas`
3. Selecciona "Private" (recomendado)
4. Clic en "Create repository"

#### B. Subir el código
\`\`\`bash
# En la carpeta raíz del proyecto
git init
git add .
git commit -m "Sistema de Gestión de Aulas completo"
git branch -M main
git remote add origin https://github.com/TU_USUARIO/sistema-gestion-aulas.git
git push -u origin main
\`\`\`

### Paso 3: Desplegar Backend en Railway

1. En Railway, clic en "New Project"
2. Selecciona "Deploy from GitHub repo"
3. Selecciona tu repositorio `sistema-gestion-aulas`
4. Railway detectará automáticamente Node.js

#### Configurar el Backend:
1. Clic en el servicio creado
2. Ve a "Settings"
3. En "Root Directory" escribe: `backend`
4. En "Start Command" escribe: `npm start`
5. Clic en "Deploy"

### Paso 4: Agregar MySQL en Railway

1. En tu proyecto Railway, clic en "+ New"
2. Selecciona "Database" → "Add MySQL"
3. Railway creará automáticamente la base de datos
4. Clic en el servicio MySQL
5. Ve a "Connect" y copia los datos de conexión

### Paso 5: Configurar Variables de Entorno

1. Clic en tu servicio de backend
2. Ve a "Variables"
3. Agrega las siguientes variables:

\`\`\`
# Base de datos (Railway las proporciona automáticamente)
DB_HOST=mysql.railway.internal
DB_USER=root
DB_PASSWORD=(Railway lo genera)
DB_NAME=railway
DB_PORT=3306

# Puerto
PORT=3000

# Sesión
SESSION_SECRET=tu_secreto_super_seguro_aqui_123456

# Frontend
FRONTEND_URL=https://tu-frontend.railway.app

# Email (Gmail)
EMAIL_USER=tucorreo@gmail.com
EMAIL_PASS=tu_app_password_de_gmail

# Twilio (WhatsApp)
TWILIO_ACCOUNT_SID=tu_account_sid
TWILIO_AUTH_TOKEN=tu_auth_token
TWILIO_WHATSAPP_FROM=whatsapp:+14155238886

# URL base del backend (Railway la genera)
BASE_URL=https://tu-backend.railway.app
\`\`\`

**NOTA:** Railway asigna automáticamente las variables de MySQL. Solo necesitas agregar las demás.

### Paso 6: Importar la Base de Datos

#### A. Conectar a MySQL de Railway
\`\`\`bash
# Instalar Railway CLI
npm i -g @railway/cli

# Login
railway login

# Conectar al proyecto
railway link

# Conectar a MySQL
railway connect mysql
\`\`\`

#### B. Importar el schema
\`\`\`bash
# Una vez conectado a MySQL
mysql -h mysql.railway.internal -u root -p railway < database/schema.sql
\`\`\`

O usa un cliente como **MySQL Workbench**:
1. Copia los datos de conexión de Railway
2. Crea nueva conexión en Workbench
3. Ejecuta el archivo `database/schema.sql`

### Paso 7: Desplegar Frontend en Railway

1. En tu proyecto Railway, clic en "+ New"
2. Selecciona "Empty Service"
3. Conecta el mismo repositorio GitHub
4. En "Settings":
   - Root Directory: `frontend`
   - Builder: `Nixpacks`
5. Crea un archivo `frontend/package.json`:

\`\`\`json
{
  "name": "frontend-aulas",
  "version": "1.0.0",
  "scripts": {
    "start": "npx http-server -p $PORT"
  }
}
\`\`\`

6. Clic en "Deploy"

### Paso 8: Conectar Frontend con Backend

1. Railway te dará 2 URLs:
   - Backend: `https://tu-backend.railway.app`
   - Frontend: `https://tu-frontend.railway.app`

2. Actualiza TODOS los archivos JS del frontend:

\`\`\`javascript
// En login.js, dashboard.js, rooms.js, reservations.js, etc.
const API_URL = 'https://tu-backend.railway.app/api';
\`\`\`

3. Actualiza la variable de entorno en el backend:
\`\`\`
FRONTEND_URL=https://tu-frontend.railway.app
\`\`\`

4. Haz commit y push:
\`\`\`bash
git add .
git commit -m "Actualizar URLs de producción"
git push
\`\`\`

Railway desplegará automáticamente los cambios.

---

## 🚀 OPCIÓN 2: RENDER (ALTERNATIVA)

### Paso 1: Crear cuenta en Render
1. Ve a https://render.com
2. Regístrate con GitHub

### Paso 2: Desplegar Backend

1. Clic en "New +" → "Web Service"
2. Conecta tu repositorio GitHub
3. Configuración:
   - Name: `aulas-backend`
   - Root Directory: `backend`
   - Environment: `Node`
   - Build Command: `npm install`
   - Start Command: `npm start`
   - Plan: `Free`

4. Variables de entorno (igual que Railway)

### Paso 3: Crear Base de Datos MySQL

**IMPORTANTE:** Render NO ofrece MySQL gratis. Usa estas alternativas:

#### Opción A: PlanetScale (MySQL gratis)
1. Ve a https://planetscale.com
2. Crea cuenta y nueva base de datos
3. Copia las credenciales
4. Agrégalas en Render

#### Opción B: Railway solo para MySQL
1. Crea proyecto en Railway
2. Solo agrega MySQL
3. Usa las credenciales en Render

### Paso 4: Desplegar Frontend

1. En Render, clic en "New +" → "Static Site"
2. Conecta tu repositorio
3. Configuración:
   - Name: `aulas-frontend`
   - Root Directory: `frontend`
   - Build Command: `echo "No build needed"`
   - Publish Directory: `.`

4. Actualiza las URLs en el código

---

## 🚀 OPCIÓN 3: VERCEL + RAILWAY (FRONTEND RÁPIDO)

### Backend y Base de Datos en Railway
Sigue los pasos 1-6 de la Opción 1 (Railway)

### Frontend en Vercel

1. Ve a https://vercel.com
2. Importa tu repositorio GitHub
3. Configuración:
   - Root Directory: `frontend`
   - Framework Preset: `Other`
   - Output Directory: `.`

4. Deploy

5. Actualiza las URLs en el código

---

## 🔧 CONFIGURACIÓN DE CORREO (GMAIL)

### Obtener App Password de Gmail

1. Ve a tu cuenta Google: https://myaccount.google.com
2. Seguridad → Verificación en 2 pasos (actívala si no está)
3. Contraseñas de aplicaciones
4. Selecciona "Correo" y "Otro dispositivo"
5. Copia la contraseña de 16 dígitos
6. Úsala en `EMAIL_PASS`

---

## 📱 CONFIGURACIÓN DE TWILIO (WHATSAPP)

### Obtener credenciales de Twilio

1. Ve a https://www.twilio.com/try-twilio
2. Crea cuenta gratuita
3. Ve al Dashboard
4. Copia:
   - Account SID
   - Auth Token
5. Ve a "Messaging" → "Try it Out" → "Send a WhatsApp message"
6. Sigue las instrucciones para configurar WhatsApp Sandbox
7. El número será: `whatsapp:+14155238886`

**IMPORTANTE:** En la versión gratuita, debes agregar cada número de WhatsApp al Sandbox.

---

## ✅ VERIFICACIÓN FINAL

### 1. Probar el Backend
\`\`\`bash
# Verifica que el API esté funcionando
curl https://tu-backend.railway.app/health
\`\`\`

### 2. Probar la Base de Datos
- Accede al login
- Inicia sesión con: `admin@admin.com` / `admin123`
- Verifica que carguen las aulas

### 3. Probar Reservas
- Crea una reserva
- Verifica que cambie el estado del aula
- Verifica que lleguen correos/WhatsApp

### 4. Probar QR
- Ve a "Aulas"
- Genera QR de un aula
- Escanéalo con tu teléfono
- Debe abrir la vista del aula

---

## 🐛 SOLUCIÓN DE PROBLEMAS COMUNES

### Error: "Cannot connect to database"
- Verifica las credenciales de MySQL en variables de entorno
- Asegúrate de haber importado el schema.sql
- Verifica que el servicio MySQL esté activo

### Error: "CORS blocked"
- Agrega `FRONTEND_URL` en las variables del backend
- Verifica la configuración de CORS en `server.js`

### Error: "404 Not Found" en las rutas
- Verifica que el `Root Directory` esté bien configurado
- Revisa que el `Start Command` sea correcto

### Las reservas no bloquean cruces de horarios
- Verifica que la zona horaria en el servidor sea correcta
- Revisa los logs del backend

### No llegan correos
- Verifica que el App Password de Gmail sea correcto
- Revisa que el correo no esté en spam
- Verifica los logs del backend

### No llegan WhatsApp
- Verifica las credenciales de Twilio
- Asegúrate de haber configurado el Sandbox
- Verifica que el número esté en formato: `whatsapp:+1234567890`

---

## 📊 MONITOREO EN TIEMPO REAL

### Railway
- Dashboard → "Logs" para ver logs en tiempo real
- "Metrics" para ver uso de CPU/RAM
- "Deployments" para ver histórico

### Render
- Dashboard → "Logs"
- Actualizaciones automáticas con cada push a GitHub

### Vercel
- Dashboard → "Deployments"
- Logs en tiempo real
- Analytics gratuito

---

## 💰 LÍMITES DE PLANES GRATUITOS

### Railway (Recomendado)
- $5 USD de crédito gratis al mes
- Suficiente para:
  - Backend 24/7
  - MySQL 24/7
  - Frontend 24/7
- Sin límite de tiempo

### Render
- Backend: 750 horas/mes
- Frontend: Ilimitado
- El backend se "duerme" tras 15 min sin uso
- Tarda ~30 seg en despertar

### Vercel
- Frontend: Ilimitado
- Actualizaciones: Ilimitadas
- Ancho de banda: 100GB/mes

---

## 🎉 ¡LISTO!

Tu sistema está ahora en producción con:
✅ Backend Node.js funcionando 24/7
✅ Base de datos MySQL con actualizaciones en tiempo real
✅ Frontend accesible desde cualquier dispositivo
✅ HTTPS automático (seguro)
✅ Correos automáticos
✅ WhatsApp automático
✅ Códigos QR funcionales

### URLs finales:
- Frontend: `https://tu-frontend.railway.app`
- Backend: `https://tu-backend.railway.app`
- Login: admin@admin.com / admin123

---

## 📞 SOPORTE

Si tienes problemas:
1. Revisa los logs en Railway/Render/Vercel
2. Verifica las variables de entorno
3. Consulta la sección de solución de problemas

¡Tu Sistema de Gestión de Aulas está listo para usarse! 🎓
