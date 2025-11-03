namespace java com.example.product
namespace cpp product

struct Product {
  1: i32 id,
  2: string name,
  3: string description,
  4: double price,
  5: i32 category_id,
  6: string sku,
  7: i32 stock_quantity,
  8: bool is_active = true,
  9: string created_at,
  10: string updated_at
}