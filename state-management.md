# State Management

## General principle

| State type | Tool | Location |
|---|---|---|
| Server state (API data) | TanStack Query | `features/<n>/api/` |
| Client state (UI state across features) | Zustand | `features/<n>/model/` |
| Local state (within component) | `useState` / `useReducer` | In component |
| URL state (filters, pagination) | `useSearchParams` | In component or hook |

## TanStack Query

```typescript
// features/products/api/useProductsQuery.ts
export function useProductsQuery(filters: ProductFilters) {
  return useQuery({
    queryKey: ['products', filters],  // filters in queryKey — important!
    queryFn: () => api.products.list(filters),
    staleTime: 1000 * 60 * 5,         // 5 minutes
  })
}

// Mutation with invalidation
export function useUpdateProductMutation() {
  const queryClient = useQueryClient()
  return useMutation({
    mutationFn: api.products.update,
    onSuccess: () => {
      queryClient.invalidateQueries({ queryKey: ['products'] })
    },
  })
}