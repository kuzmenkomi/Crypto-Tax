<div align="center">
  <img src="logo_site.png" alt="Declairo Logo" width="88" />
  <h1>Declairo</h1>
  <p>A personal project for tracking cryptocurrency transactions and estimating taxes. It brings transaction imports, portfolio views, reconciliation, and report exports into one web application.</p>

  <p>
    <img src="https://img.shields.io/badge/Python-3.11+-3776AB?style=flat-square&logo=python&logoColor=white" alt="Python 3.11+" />
    <img src="https://img.shields.io/badge/FastAPI-Backend-009688?style=flat-square&logo=fastapi&logoColor=white" alt="FastAPI" />
    <img src="https://img.shields.io/badge/React-19-61DAFB?style=flat-square&logo=react&logoColor=black" alt="React 19" />
    <img src="https://img.shields.io/badge/TypeScript-5-3178C6?style=flat-square&logo=typescript&logoColor=white" alt="TypeScript" />
    <img src="https://img.shields.io/badge/Tailwind_CSS-4-06B6D4?style=flat-square&logo=tailwindcss&logoColor=white" alt="Tailwind CSS" />
  </p>
</div>

## Screenshots

### Dashboard

| Light Mode | Dark Mode |
| :---: | :---: |
| ![Dashboard](docs/screenshots/dashboard.png) | ![Dashboard (Dark)](docs/screenshots/dashboard-dark.png) |

### Transaction Management

| Light Mode | Dark Mode |
| :---: | :---: |
| ![Transactions](docs/screenshots/transactions.png) | ![Transactions (Dark)](docs/screenshots/transactions-dark.png) |

### Tax Reports

| Light Mode | Dark Mode |
| :---: | :---: |
| ![Tax Reports](docs/screenshots/tax-report.png) | ![Tax Reports (Dark)](docs/screenshots/tax-report-dark.png) |

## Features

- Import transactions from CSV files, exchanges, and blockchain wallets.
- View portfolio balances, realized/unrealized P&L, and transaction history.
- Calculate cost basis, gains, and losses across supported tax jurisdictions (FIFO, LIFO, HIFO, Weighted Average).
- Reconcile transactions, detect audit issues, and export tax reports (CSV/PDF).
- Light and dark mode interface with multi-language support.

## Tech Stack

**Frontend:** React, TypeScript, Vite, Tailwind CSS, TanStack Query, Recharts.

**Backend:** Python, FastAPI, SQLAlchemy, Alembic, CCXT. SQLite is used for local development; the project also includes PostgreSQL, Redis, and Docker Compose configuration.

## Getting Started

Prerequisites: Python 3.11+ and Node.js 22.12+. Run the following commands in PowerShell from the project root.

### Backend

```powershell
python -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r backend/requirements.txt
Copy-Item .env.example backend/.env
.\.venv\Scripts\python.exe backend/scripts/generate_secrets.py
```

Copy the generated `JWT_SECRET_KEY` and `ENCRYPTION_KEY` into `backend/.env`. External integrations require your own API credentials and can be configured separately.

```powershell
cd backend
..\.venv\Scripts\python.exe -m uvicorn app.api.server:app --reload
```

Development mode creates the SQLite tables on startup. API documentation: <http://localhost:8000/docs>.

### Frontend

In another terminal, from the project root:

```powershell
cd frontend
npm ci
npm run dev
```

Open <http://localhost:5173>. Vite proxies `/api` requests to the local backend.

## Project Structure

- `frontend/` — web interface.
- `backend/app/` — API, calculations, and integrations.
- `backend/migrations/` — database migrations.
- `backend/app/tests/` — backend tests.
- `docs/` — additional documentation.

## Configuration

Only `.env*.example` templates belong in the repository. Local configuration, private keys, databases, backups, and generated reports are excluded through `.gitignore`. Set deployment secrets through environment variables. `VITE_*` values are public in the browser and must never contain private credentials.

## Tests

Install the backend test dependencies, then run the same coverage gate as CI:

```powershell
.\.venv\Scripts\python.exe -m pip install -r backend/requirements-test.txt
cd backend
..\.venv\Scripts\python.exe -m pytest --cov=app --cov-config=.coveragerc --cov-fail-under=65
```

Frontend checks (from `frontend/`): `npm run typecheck`, `npm test -- --run`, and `npm run build`.

## Disclaimer

Work in progress. Calculations require independent verification and do not replace professional tax advice.
