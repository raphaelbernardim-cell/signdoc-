#!/bin/bash
# .devcontainer/setup.sh
# Executado automaticamente ao criar o GitHub Codespace
# Instala todas as dependências e prepara o ambiente

set -e  # parar em caso de erro

echo ""
echo "╔══════════════════════════════════════════╗"
echo "║   SignDoc SaaS — Setup do Codespace      ║"
echo "╚══════════════════════════════════════════╝"
echo ""

# ── 1. Dependências Python ────────────────────────────────
echo "🐍 A instalar dependências Python..."
pip install --quiet \
  opencv-python-headless \
  numpy \
  pymupdf \
  python-docx \
  pillow \
  pytest

echo "✅ Python OK"

# ── 2. Backend Node ───────────────────────────────────────
echo ""
echo "⚙️  A instalar dependências do backend..."
cd backend
npm install --silent
cd ..
echo "✅ Backend OK"

# ── 3. Frontend React ────────────────────────────────────
echo ""
echo "🖥️  A instalar dependências do frontend..."
cd frontend
npm install --silent
cd ..
echo "✅ Frontend OK"

# ── 4. Criar pastas necessárias ──────────────────────────
echo ""
echo "📁 A criar estrutura de pastas..."
mkdir -p backend/uploads backend/signed backend/signatures
echo "✅ Pastas criadas"

# ── 5. Iniciar MongoDB ────────────────────────────────────
echo ""
echo "🍃 A iniciar MongoDB..."
mkdir -p /data/db
mongod --fork --logpath /tmp/mongod.log --dbpath /data/db
echo "✅ MongoDB a correr"

# ── 6. Ficheiros .env ────────────────────────────────────
echo ""
echo "📝 A criar ficheiros .env..."

if [ ! -f backend/.env ]; then
cat > backend/.env << 'EOF'
PORT=5000
MONGO_URI=mongodb://localhost:27017/signdoc
JWT_SECRET=signdoc_codespace_dev_secret_2026
NODE_ENV=development
EOF
echo "   ✅ backend/.env criado"
fi

if [ ! -f frontend/.env ]; then
cat > frontend/.env << 'EOF'
REACT_APP_API_URL=http://localhost:5000/api
REACT_APP_ENV=development
EOF
echo "   ✅ frontend/.env criado"
fi

# ── 7. Verificar script Python ───────────────────────────
echo ""
echo "🔍 A verificar extractor Python..."
cd backend
python3 extract_signature.py --help > /dev/null 2>&1 && echo "✅ Python extractor OK" || echo "⚠️  Verificar dependências Python"
cd ..

# ── 8. Mensagem final ─────────────────────────────────────
echo ""
echo "╔══════════════════════════════════════════════════════╗"
echo "║  ✅ Ambiente pronto! Para iniciar a app:             ║"
echo "║                                                       ║"
echo "║  Terminal 1:  cd backend && npm run dev              ║"
echo "║  Terminal 2:  cd frontend && npm start               ║"
echo "║                                                       ║"
echo "║  A app abre automaticamente no browser do Codespace  ║"
echo "╚══════════════════════════════════════════════════════╝"
echo ""
