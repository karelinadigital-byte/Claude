# API Reference

## Base URL

- Dev: `http://localhost:3001/api`
- Prod: `https://api.myapp.com/api`

Всі відповіді у форматі `{ success: boolean, data?: T, error?: { code, message } }`.

---

## Products

### GET /products
Список продуктів з фільтрацією.

**Query params:**
- `category` — string, slug категорії
- `minPrice` / `maxPrice` — number
- `page` — number (default: 1)
- `limit` — number (default: 20, max: 100)

**Відповідь:**
```json
{
  "success": true,
  "data": {
    "items": [{ "id": "...", "name": "...", "price": "99.99", "slug": "..." }],
    "total": 150,
    "page": 1,
    "limit": 20
  }
}
```

### GET /products/:slug
Один продукт за slug.

### POST /products
Створити продукт. Тільки `ADMIN` і `MANAGER`.

**Body:** `{ name, description?, price, stock, categoryId }`

### PATCH /products/:id
Оновити продукт. Тільки `ADMIN` і `MANAGER`.

---

## Orders

### GET /orders
Список замовлень поточного юзера. Потрібна авторизація.

### POST /orders
Створити замовлення з поточного кошика.

**Автоматично:**
- Зменшує `stock` продуктів
- Очищає кошик
- Відправляє email підтвердження

### PATCH /orders/:id/status
Змінити статус замовлення. Тільки `ADMIN`.
**Body:** `{ status: 'PROCESSING' | 'SHIPPED' | 'DELIVERED' | 'CANCELLED' }`

---

## Auth

### POST /auth/login
**Body:** `{ email, password }`
**Відповідь:** `{ accessToken, refreshToken, user }`

### POST /auth/refresh
**Body:** `{ refreshToken }`
**Відповідь:** `{ accessToken }`

### POST /auth/logout
Інвалідує refresh token.

---

## Коди помилок

| Code | HTTP | Опис |
|---|---|---|
| `UNAUTHORIZED` | 401 | Відсутній або невалідний токен |
| `FORBIDDEN` | 403 | Недостатньо прав |
| `NOT_FOUND` | 404 | Ресурс не знайдено |
| `VALIDATION_ERROR` | 400 | Невалідні дані запиту |
| `CONFLICT` | 409 | Конфлікт (напр. email вже існує) |
| `INSUFFICIENT_STOCK` | 422 | Недостатньо товару на складі |
