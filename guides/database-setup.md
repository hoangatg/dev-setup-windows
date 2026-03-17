# 🗄️ Database Setup

## PostgreSQL 17
```powershell
winget install PostgreSQL.PostgreSQL
```

## Redis 8 (via Docker)
```powershell
docker run -d --name redis -p 6379:6379 --restart unless-stopped redis:8-alpine
```

## MongoDB 8 (via Docker)
```powershell
docker run -d --name mongo -p 27017:27017 --restart unless-stopped mongo:8
```

## Database GUI
```powershell
winget install dbeaver.dbeaver
```

DBeaver is a universal database tool supporting PostgreSQL, MySQL, MongoDB, Redis, SQLite, and 80+ databases.
