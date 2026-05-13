# Архітектура системи

## Структура директорій (Feature-Sliced Design)

```
src/
├── app/          # Next.js App Router — layout, providers, глобальні стилі
├── pages/        # Сторінки (page.tsx)
├── widgets/      # Складні блоки з кількох фіч: Header, Sidebar, ProductGrid
├── features/     # Фічі з UI + логікою: auth, cart, product-filters
├── entities/     # Бізнес-сутності: user, product, order
├── shared/       # Утиліти, UI-кіт, хуки без бізнес-логіки
```

**Правило імпортів:** шари можуть імпортувати тільки нижчі шари.
`widgets` → `features` → `entities` → `shared`. Ніяких зворотних залежностей.

## Структура фічі

```
features/product-filters/
├── ui/
│   ├── FilterPanel.tsx
│   └── FilterPanel.module.scss
├── api/
│   └── useProductFilters.ts    # TanStack Query хук
├── model/
│   └── filters.store.ts        # Zustand store якщо потрібен
└── index.ts                    # Barrel: тільки публічне API фічі
```

## Ключові архітектурні рішення

**Серверний стан** — TanStack Query. Ніякого прямого fetch у компонентах.
Хуки живуть у `features/<name>/api/`.

**Клієнтський стан** — Zustand. Store живе у `features/<name>/model/`.
Мутувати тільки через actions, не напряму.

**Роутинг** — Next.js App Router. Динамічні сегменти: `[id]`, `[...slug]`.
Route handlers у `app/api/` для BFF патернів.

**Форми** — React Hook Form + Zod для валідації.
Схема валідації у тому самому файлі що й форма.

## Де що знаходити

- Глобальні типи і константи → `shared/lib/`
- UI-компоненти без логіки → `shared/ui/`
- Утилітарні хуки → `shared/hooks/`
- API клієнт (axios instance) → `shared/api/client.ts`
- ENV змінні → тільки через `src/config/env.ts`, не `process.env` напряму
