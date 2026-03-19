# 🚀 SignDoc — Guia Completo GitHub

## Opção A: GitHub Codespaces (recomendado — corre no browser, zero instalação)
## Opção B: Clonar e correr localmente
## Opção C: Deploy automático com GitHub Actions

---

## ⚡ OPÇÃO A — GitHub Codespaces (mais fácil)

Corre a app directamente no browser sem instalar nada no teu computador.

### Passo 1 — Criar o repositório no GitHub

1. Vai a **github.com** → clica em **"New repository"**
2. Nome: `signdoc`
3. Visibilidade: **Private** (recomendado)
4. ✅ Marcar "Add a README file"
5. Clica **"Create repository"**

### Passo 2 — Fazer upload dos ficheiros

**Opção rápida via interface GitHub:**
1. No repositório, clica **"Add file" → "Upload files"**
2. Arrasta todos os ficheiros para a estrutura correcta:

```
signdoc/                          ← raiz do repositório
├── .devcontainer/
│   ├── devcontainer.json         ← configuração do Codespace
│   └── setup.sh                  ← script de instalação automática
├── .github/
│   └── workflows/
│       ├── frontend.yml          ← CI/CD frontend
│       └── backend.yml           ← CI/CD backend
├── backend/
│   ├── server.js
│   ├── sign-complete.js
│   ├── extract-routes.js
│   ├── extract_signature.py
│   ├── remove_bg.py
│   └── package.json              ← (usar o backend-package.json)
├── frontend/
│   ├── src/
│   │   ├── App.jsx               ← (usar o SignFlow.jsx)
│   │   ├── api.js
│   │   └── index.js              ← (criar — ver abaixo)
│   └── package.json              ← (usar o frontend-package.json)
├── docker-compose.yml
├── .gitignore
└── README.md
```

**Opção via terminal (mais rápido):**
```bash
# No teu computador, cria a estrutura e faz push
git clone https://github.com/SEU_UTILIZADOR/signdoc.git
cd signdoc

# Cria a estrutura de pastas
mkdir -p .devcontainer .github/workflows backend/uploads backend/signed backend/signatures frontend/src frontend/public

# Copia os ficheiros gerados para os sítios certos
cp devcontainer.json   .devcontainer/
cp setup.sh            .devcontainer/
cp frontend.yml        .github/workflows/
cp backend.yml         .github/workflows/
cp server.js           backend/
cp sign-complete.js    backend/
cp extract-routes.js   backend/
cp extract_signature.py backend/
cp remove_bg.py        backend/
cp backend-package.json backend/package.json
cp SignFlow.jsx        frontend/src/App.jsx
cp api.js              frontend/src/
cp frontend-package.json frontend/package.json
cp .gitignore          .

# Criar ficheiros necessários
touch backend/uploads/.gitkeep backend/signed/.gitkeep backend/signatures/.gitkeep

# Push
git add .
git commit -m "feat: SignDoc SaaS inicial"
git push origin main
```

### Passo 3 — Abrir o Codespace

1. No repositório GitHub, clica no botão verde **"<> Code"**
2. Clica no separador **"Codespaces"**
3. Clica **"Create codespace on main"**
4. Aguarda ~3 minutos (instala tudo automaticamente)
5. O VS Code abre no browser com tudo pronto!

### Passo 4 — Iniciar a app no Codespace

Abre **dois terminais** no VS Code (ícone `+` no terminal):

```bash
# Terminal 1 — Backend
cd backend && npm run dev
```

```bash
# Terminal 2 — Frontend
cd frontend && npm start
```

A app abre automaticamente no browser do Codespace! 🎉

---

## 💻 OPÇÃO B — Clonar e correr localmente

```bash
# 1. Clonar
git clone https://github.com/SEU_UTILIZADOR/signdoc.git
cd signdoc

# 2. Backend
cd backend
cp .env.example .env     # editar com os teus valores
npm install
pip install opencv-python-headless numpy pymupdf python-docx pillow

# 3. Frontend
cd ../frontend
cp .env.example .env
npm install

# 4. Iniciar (3 terminais)
mongod --dbpath /data/db          # Terminal 1
cd backend && npm run dev          # Terminal 2
cd frontend && npm start           # Terminal 3
```

Aceder em: **http://localhost:3000**

---

## 🚀 OPÇÃO C — Deploy automático (GitHub Actions)

### Configurar secrets no GitHub

Vai ao repositório → **Settings → Secrets and variables → Actions → New repository secret**

Adicionar estes secrets:

| Secret | Onde obter | Para quê |
|--------|------------|---------|
| `VERCEL_TOKEN` | vercel.com/account/tokens | Deploy frontend |
| `VERCEL_ORG_ID` | vercel.com/account (Settings) | Deploy frontend |
| `VERCEL_PROJECT_ID` | vercel.com → projeto → Settings | Deploy frontend |
| `RAILWAY_TOKEN` | railway.app → Account → Tokens | Deploy backend |
| `REACT_APP_API_URL` | URL do backend no Railway | Frontend sabe onde está a API |

### Como obter cada token

**Vercel:**
```
1. Vai a vercel.com → Login com GitHub
2. "Add New Project" → importa o repositório signdoc
3. Root Directory: frontend
4. Account → Settings → Tokens → "Create Token"
5. Copia o VERCEL_TOKEN
6. O VERCEL_ORG_ID e VERCEL_PROJECT_ID aparecem nas Settings do projecto
```

**Railway:**
```
1. Vai a railway.app → Login com GitHub
2. "New Project" → "Deploy from GitHub repo" → signdoc
3. Root Directory: backend
4. Account Settings → Tokens → "New Token"
5. Adiciona as variáveis de ambiente no Railway:
   MONGO_URI, JWT_SECRET, NODE_ENV=production
```

**MongoDB Atlas (base de dados gratuita):**
```
1. cloud.mongodb.com → "Build a Database" → Free tier (M0)
2. Região: Europe (mais próximo de Moçambique)
3. Connect → Drivers → copia a connection string
4. Adiciona como MONGO_URI no Railway
```

### Após configurar os secrets

Qualquer push para `main` faz deploy automático:
```bash
git add .
git commit -m "feat: nova funcionalidade"
git push origin main
# → GitHub Actions faz build + deploy automaticamente
```

---

## 📁 Ficheiro index.js necessário para o frontend

Cria `frontend/src/index.js`:

```javascript
import React from 'react';
import ReactDOM from 'react-dom/client';
import App from './App';

const root = ReactDOM.createRoot(document.getElementById('root'));
root.render(
  <React.StrictMode>
    <App />
  </React.StrictMode>
);
```

Cria `frontend/public/index.html`:

```html
<!DOCTYPE html>
<html lang="pt">
  <head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <meta name="theme-color" content="#0f1c2e" />
    <title>SignDoc — Assinatura Digital</title>
  </head>
  <body>
    <noscript>É necessário JavaScript para correr esta aplicação.</noscript>
    <div id="root"></div>
  </body>
</html>
```

---

## 🔧 Integrar as novas rotas no server.js

Adiciona estas linhas no `backend/server.js` antes do `app.listen(...)`:

```javascript
// Rotas de extração de assinatura
const extractRoutes = require("./extract-routes");
app.use("/api", extractRoutes);

// Rotas de assinatura completa (com pdf-lib)
const signComplete = require("./sign-complete");
app.use("/api/sign", signComplete);
```

---

## ✅ Verificar se está tudo a funcionar

```bash
# Testar a API
curl http://localhost:5000/api/system/status \
  -H "Authorization: Bearer SEU_TOKEN"

# Resposta esperada:
# { "python": true, "opencv": true, "pymupdf": true, ... }
```

---

## 🆓 Custos — tudo gratuito

| Serviço | Plano | Limite gratuito |
|---------|-------|-----------------|
| GitHub Codespaces | Free | 60h/mês |
| Vercel | Hobby | Ilimitado para projectos pessoais |
| Railway | Starter | 5$/mês de crédito gratuito |
| MongoDB Atlas | M0 | 512 MB grátis |

**Para um projecto pessoal ou pequena equipa, o custo é €0/mês.**
