# Blue-Green-Deployment

# Blue-Green Deployment with Nginx, Docker & GitHub Actions

A complete production-ready **Blue-Green Deployment** example using:

* FastAPI
* Docker
* Docker Compose
* Nginx
* GitHub Actions
* Zero-downtime switch script

---

## 🚀 Features

* 100% zero-downtime deployments
* Switch Blue ↔ Green with one command
* Health check endpoints
* Nginx traffic routing
* CI/CD pipeline using GitHub Actions
* Easy rollback
* Fully containerized

---

## 🔧 Prerequisites

Install:

### Docker

### Docker Compose

### Git

### curl

See full installation commands in the blog.

---

## 📥 Clone Repository

```
git clone https://github.com/sanukam101/blue-green-deployment
cd blue-green-deployment
```

---

## ▶️ Start Services

```
docker compose up --build -d
```

---

## 🩺 Test Health Endpoints

```
curl http://localhost
curl http://localhost:8001/health    # blue
curl http://localhost:8002/health    # green
```

---

## 🔄 Switch Traffic

### Switch to Green

```
bash scripts/switch.sh green
```

### Switch to Blue

```
bash scripts/switch.sh blue
```

---

## 🤖 CI/CD (GitHub Actions)

Push to `main` → auto deploys → auto switches traffic.

---

## 📦 Project Structure

```
app_blue/
app_green/
nginx/
scripts/
docker-compose.yml
README.md
```


# BLUE-GREEN-DEPLOYMENT
