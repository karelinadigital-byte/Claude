# API Конвенції

## Структура відповіді

Всі API ендпоінти повертають єдину структуру:

```typescript
// Успіх
{ success: true, data: T }

// Помилка
{ success: false, error: { code: string, message: string } }
```

Ніколи не повертати `data: null` при помилці і `error` при успіху.

## Іменування ендпоінтів

- RESTful: `GET /products`, `POST /products`, `GET /products/:id`, `PATCH /products/:id`
- Дієслово тільки для не-CRUD: `POST /products/:id/publish`
- Завжди kebab-case: `/product-categories`, не `/productCategories`

## Валідація

- Всі вхідні дані валідуються через Zod-схеми
- Схеми живуть у `src/schemas/` поруч з відповідним роутером
- 400 Bad Request якщо валідація не пройшла

## Авторизація

- JWT в `Authorization: Bearer <token>` header
- Middleware `requireAuth` на всіх захищених роутах
- `requireRole('admin')` для адмін-ендпоінтів
