# Развёртывание ClickHouse в Kubernetes (Minikube)

## Структура

- `namespace.yaml` - создаём отдельный namespace для ClickHouse
- `configmap.yaml` - конфигурация пользователей (логины и пароли)
- `deployment.yaml` - манифест с ClickHouse
- `service.yaml` - сервис для доступа к ClickHouse
- `deploy.sh` - скрипт для быстро деплоя

## Как запустить

### 1. Запускаем minikube

```bash
minikube start
```

### 2. Деплой ClickHouse

Можно скриптом:
```bash
chmod +x deploy.sh
./deploy.sh
```

Можно вручную применить манифесты:
```bash
kubectl apply -f namespace.yaml
kubectl apply -f configmap.yaml
kubectl apply -f deployment.yaml
kubectl apply -f service.yaml
```

### 3. Подключаемся к ClickHouse

Пробрасываем порт:
```bash
kubectl port-forward -n clickhouse svc/clickhouse 8123:8123
```

Проверка работы:
```bash
curl "http://localhost:8123/?user=admin&password=admin123" --data "SELECT 1"
```