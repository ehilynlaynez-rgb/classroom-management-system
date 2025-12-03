# ⚡ DESPLIEGUE RÁPIDO - 15 MINUTOS

## La forma MÁS RÁPIDA de poner tu sistema en línea

---

## 🎯 OPCIÓN ULTRA RÁPIDA: RAILWAY (TODO EN UNO)

### ⏱️ Tiempo estimado: 15 minutos

---

## 📝 REQUISITOS PREVIOS

- [ ] Cuenta de GitHub (gratis)
- [ ] Cuenta de Gmail (para correos)
- [ ] Cuenta de Twilio (opcional, para WhatsApp)

---

## 🚀 PASOS

### 1️⃣ Preparar el Código (2 minutos)

#### Crear archivo `frontend/package.json`:
\`\`\`bash
cd frontend
echo '{
  "name": "frontend-aulas",
  "version": "1.0.0",
  "scripts": {
    "start": "npx http-server -p ${PORT:-8080}"
  }
}' > package.json
\`\`\`

#### Actualizar `backend/server.js`:
Agrega después de `const app = express();`:

\`\`\`javascript
// CORS para producción
app.use(cors({
  origin: process.env.FRONTEND_URL || '*',
  credentials: true
}));
\`\`\`

---

### 2️⃣ Subir a GitHub (3 minutos)

\`\`\`bash
# En la carpeta raíz del proyecto
git init
git add .
git commit -m "Sistema completo"
git branch -M main

# Ve a github.com/new y crea un repo llamado "sistema-aulas"
# Luego ejecuta (reemplaza TU_USUARIO):
git remote add origin https://github.com/TU_USUARIO/sistema-aulas.git
git push -u origin main
\`\`\`

---

### 3️⃣ Desplegar en Railway (5 minutos)

#### A. Crear proyecto
1. Ve a https://railway.app
2. "Start a New Project"
3. "Deploy from GitHub repo"
4. Selecciona `sistema-aulas`

#### B. Configurar Backend
1. Railway crea un servicio automáticamente
2. Clic en el servicio → "Settings"
3. **Root Directory:** `backend`
4. **Start Command:** `npm start`
5. Guarda

#### C. Agregar MySQL
1. En tu proyecto, clic "+ New"
2. "Database" → "Add MySQL"
3. Listo (Railway lo configura automáticamente)

#### D. Variables de Entorno
1. Clic en tu servicio backend
2. "Variables" → "RAW Editor"
3. Pega esto (edita los valores):

\`\`\`env
PORT=3000
SESSION_SECRET=miclave-super-secreta-123456
EMAIL_USER=tucorreo@gmail.com
EMAIL_PASS=tu_app_password_aqui
TWILIO_ACCOUNT_SID=opcional
TWILIO_AUTH_TOKEN=opcional
TWILIO_WHATSAPP_FROM=whatsapp:+14155238886
\`\`\`

4. Railway agrega automáticamente las variables de MySQL
5. Guarda

---

### 4️⃣ Importar Base de Datos (2 minutos)

#### Opción A: Desde Railway CLI
\`\`\`bash
npm i -g @railway/cli
railway login
railway link
railway run mysql -h mysql.railway.internal -u root -p railway < database/schema.sql
\`\`\`

#### Opción B: MySQL Workbench
1. En Railway, clic en MySQL → "Connect"
2. Copia: Host, Port, User, Password
3. Abre MySQL Workbench
4. Nueva conexión con esos datos
5. Ejecuta `database/schema.sql`

---

### 5️⃣ Desplegar Frontend (2 minutos)

1. En Railway, clic "+ New" → "Empty Service"
2. Conecta el mismo repo GitHub
3. Clic en el servicio → "Settings"
4. **Root Directory:** `frontend`
5. Clic "Deploy"

---

### 6️⃣ Conectar Frontend y Backend (1 minuto)

Railway te da 2 URLs:

**Backend:** `https://aulas-backend-production-xxxx.up.railway.app`
**Frontend:** `https://aulas-frontend-production-xxxx.up.railway.app`

#### Actualizar código:

Edita estos archivos y reemplaza `http://localhost:3000/api` con tu URL de backend:

- `frontend/js/login.js`
- `frontend/js/dashboard.js`
- `frontend/js/rooms.js`
- `frontend/js/reservations.js`
- `frontend/js/resources.js`
- `frontend/js/history.js`
- `frontend/js/users.js`

Ejemplo en `login.js`:
\`\`\`javascript
const API_URL = 'https://aulas-backend-production-xxxx.up.railway.app/api';
\`\`\`

#### Actualizar variable en backend:
En Railway, servicio backend → Variables:
\`\`\`env
FRONTEND_URL=https://aulas-frontend-production-xxxx.up.railway.app
\`\`\`

#### Push cambios:
\`\`\`bash
git add .
git commit -m "URLs de producción"
git push
\`\`\`

Railway redespliega automáticamente (30 segundos).

---

## ✅ VERIFICAR QUE TODO FUNCIONA

1. Abre tu frontend: `https://tu-frontend.railway.app`
2. Login: `admin@admin.com` / `admin123`
3. Verifica que carguen las aulas
4. Crea una reserva de prueba
5. ¡Listo!

---

## 🎉 ¡TERMINADO EN 15 MINUTOS!

Tu sistema está en línea con:
- ✅ Backend funcionando 24/7
- ✅ MySQL en tiempo real
- ✅ Frontend responsive
- ✅ HTTPS automático
- ✅ Correos y WhatsApp

---

## 📱 APP PASSWORD DE GMAIL (EXTRA 2 MIN)

1. https://myaccount.google.com
2. Seguridad → Verificación en 2 pasos (actívala)
3. Contraseñas de aplicaciones
4. "Correo" → "Otro" → "Sistema Aulas"
5. Copia la clave de 16 dígitos
6. Úsala en `EMAIL_PASS`

---

## 🔥 TIPS PRO

### Actualizar el sistema:
\`\`\`bash
# Haces cambios en el código
git add .
git commit -m "Mejoras"
git push
# Railway redespliega automáticamente
\`\`\`

### Ver logs en tiempo real:
- Railway Dashboard → tu servicio → "Logs"

### Agregar más recursos/aulas:
- Accede al sistema
- Ve a la sección correspondiente
- O ejecuta SQL directo en Railway

---

## 🆘 PROBLEMAS COMUNES

### "Cannot connect to database"
→ Espera 2 minutos a que MySQL inicie

### "CORS error"
→ Verifica `FRONTEND_URL` en variables del backend

### "404 en login"
→ Verifica que el Root Directory sea `frontend`

---

## 💰 COSTO

**$0 USD** (Railway da $5/mes gratis, suficiente para este sistema)

---

¡Disfruta tu Sistema de Gestión de Aulas en línea! 🎓
