namespace java com.example.order
namespace py order_service

// Define an order item
struct OrderItem {
  1: i32 productId,
  2: string name,
  3: double price,
  4: i32 quantity
}

// Define an order
struct Order {
  1: i64 orderId,
  2: string customerName,
  3: string customerEmail,
  4: list<OrderItem> items,
  5: double totalAmount,
  6: string status,
  7: i64 createdAt
}

// Exception for when an order is not found
exception OrderNotFoundException {
  1: string message
}

// Exception for invalid order data
exception InvalidOrderException {
  1: string message
}

// The main order service
service OrderService {
  // Create a new order
  i64 createOrder(1: Order order) throws (1: InvalidOrderException e),
  
  // Get an order by ID
  Order getOrder(1: i64 orderId) throws (1: OrderNotFoundException e),
  
  // Update an existing order
  void updateOrder(1: Order order) throws (1: OrderNotFoundException e, 2: InvalidOrderException e),
  
  // Delete an order
  void deleteOrder(1: i64 orderId) throws (1: OrderNotFoundException e),
  
  // Get all orders for a customer
  list<Order> getOrdersByCustomer(1: string customerEmail),
  
  // Change the status of an order
  void updateOrderStatus(1: i64 orderId, 2: string newStatus) throws (1: OrderNotFoundException e)
}