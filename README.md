# 📝 TodoApp-PIAIC

A full-stack Todo application built with Next.js, FastAPI, and Better Auth for JWT authentication.

## ✨ Features

- ✅ Create, read, update, and delete tasks
- ✅ Toggle task completion status
- ✅ Secure authentication with Better Auth + JWT
- ✅ Row-level security - users only see their own tasks
- ✅ Responsive design with Tailwind CSS
- ✅ Real-time updates

## 🛠️ Technology Stack

### Frontend
- **Framework:** Next.js 16+ with App Router
- **Language:** TypeScript
- **Styling:** Tailwind CSS
- **Authentication:** Better Auth with JWT

### Backend
- **Framework:** FastAPI
- **Language:** Python 3.11+
- **ORM:** SQLModel
- **Database:** PostgreSQL (Neon Serverless)

## 🚀 Quick Start

### Prerequisites
- Node.js 18+
- Python 3.11+
- Docker (optional but recommended)

### Using Docker Compose (Easiest)

```bash
# Clone and navigate to the project
git clone <your-repo-url>
cd TodoApp-PIAIC

# Start all services
docker-compose up -d

# Access the application
# Frontend: http://localhost:3000
# API: http://localhost:8000
# API Documentation: http://localhost:8000/docs
```

### Manual Setup

#### 1. Backend Setup

```bash
cd backend

# Create virtual environment
python -m venv venv

# Activate (choose your OS)
# Windows:
venv\Scripts\activate
# macOS/Linux:
source venv/bin/activate

# Install dependencies
pip install -r requirements.txt

# Configure environment
# Copy .env.example to .env and add your database URL
cp .env.example .env

# Start the server
python main.py
```

#### 2. Frontend Setup

```bash
cd frontend

# Install dependencies
npm install

# Configure environment
# Copy .env.example to .env.local and add your backend URL
echo "NEXT_PUBLIC_API_URL=http://localhost:8000" > .env.local

# Start the development server
npm run dev
```

## 📚 API Documentation

Once the backend is running, visit:
- **Swagger UI:** http://localhost:8000/docs
- **ReDoc:** http://localhost:8000/redoc

### Authentication

All task endpoints require JWT authentication. Include the token in the `Authorization` header:

```
Authorization: Bearer <your-jwt-token>
```

### Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| `GET` | `/api/tasks` | List all tasks for current user |
| `POST` | `/api/tasks` | Create a new task |
| `GET` | `/api/tasks/{id}` | Get specific task details |
| `PUT` | `/api/tasks/{id}` | Update a task |
| `DELETE` | `/api/tasks/{id}` | Delete a task |
| `PATCH` | `/api/tasks/{id}/complete` | Toggle completion status |

## 🔐 Environment Variables

### Backend (.env)

| Variable | Description |
|----------|-------------|
| `DATABASE_URL` | PostgreSQL connection string |
| `JWT_SECRET_KEY` | Secret key for JWT signing |
| `JWT_ALGORITHM` | JWT algorithm (default: HS256) |
| `FRONTEND_URL` | Frontend URL for CORS |
| `BETTER_AUTH_SECRET` | Shared secret with Better Auth |

### Frontend (.env.local)

| Variable | Description |
|----------|-------------|
| `NEXT_PUBLIC_API_URL` | Backend API URL |
| `BETTER_AUTH_SECRET` | Must match backend secret |

## 📁 Project Structure

```
TodoApp-PIAIC/
├── specs/                 # Spec-driven documentation
│   ├── features/         # Feature requirements
│   ├── api/              # API specifications
│   ├── database/         # Database schema
│   └── ui/               # UI component specs
├── backend/              # FastAPI application
│   ├── routes/           # API route handlers
│   ├── models.py         # SQLModel schemas
│   ├── auth_middleware.py # JWT middleware
│   └── ...
├── frontend/             # Next.js application
│   ├── src/
│   │   ├── app/          # Pages (login, register, home)
│   │   ├── components/   # React components
│   │   └── lib/          # Utilities, API, auth
│   └── ...
├── docker-compose.yml    # Development environment
├── render.yaml          # Render deployment config
└── vercel.json          # Vercel deployment config
```

## 🚢 Deployment

### Backend on Render

1. Push code to GitHub
2. In Render Dashboard, click "New Web Service"
3. Connect your GitHub repo
4. Configure:
   - Build Command: `pip install -r requirements.txt`
   - Start Command: `gunicorn -w 4 -k uvicorn.workers.UvicornWorker main:app`
5. Add environment variables from `.env.example`
6. Create a PostgreSQL database and link it

### Frontend on Vercel

1. Push code to GitHub
2. In Vercel, import the project
3. Configure:
   - Framework: Next.js
   - Root Directory: `frontend`
4. Add environment variables
5. Deploy!

## 🧪 Development

### Running Tests

Backend:
```bash
cd backend
pytest
```

Frontend:
```bash
cd frontend
npm test
```

### Database Migrations

Tables are auto-created on startup. For production, consider using Alembic.

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch: `git checkout -b feature/my-feature`
3. Commit changes: `git commit -am 'Add some feature'`
4. Push to branch: `git push origin feature/my-feature`
5. Submit a pull request

## 📝 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🙏 Acknowledgments

- Better Auth - Authentication made simple
- FastAPI - Modern, fast web framework
- Next.js - The React Framework for the Web
- Tailwind CSS - Utility-first CSS framework

---

Built with ❤️ for PIAIC
