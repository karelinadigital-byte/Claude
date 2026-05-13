# Create a migration after schema changes
pnpm -F api prisma migrate dev --name add_product_tags

# Apply migrations in production
pnpm -F api prisma migrate deploy