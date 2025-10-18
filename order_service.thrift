namespace java com.example.order
namespace py order_service
namespace cpp order_service

// Enum for order status
enum OrderStatus {
    PENDING = 1,
    CONFIRMED = 2,
    PROCESSING = 3,
    SHIPPED = 4,
    DELIVERED = 5,
    CANCELLED = 6
}

// Struct for order items
struct OrderItem {
    1: required i32 productId,
    2: required string productName,
    3: required i32 quantity,
    4: required double price
}

// Struct for order
struct Order {
    1: required i64 orderId,
    2: required string customerId,
    3: required list<OrderItem> items,
    4: required double totalAmount,
    5: required string currency,
    6: required string shippingAddress,
    7: required OrderStatus status,
    8: required i64 createdAt,
    9: optional i64 updatedAt
}

// Exception definitions
exception OrderNotFoundException {
    1: string message
}

exception InvalidOrderException {
    1: string message
}

exception OrderProcessingException {
    1: string message
}

// Main service definition
service OrderService {
    // Create a new order
    Order createOrder(1: Order order) throws (1: InvalidOrderException e),
    
    // Get order by ID
    Order getOrder(1: i64 orderId) throws (1: OrderNotFoundException e),
    
    // Update order status
    bool updateOrderStatus(1: i64 orderId, 2: OrderStatus status) throws (1: OrderNotFoundException e),
    
    // Cancel order
    bool cancelOrder(1: i64 orderId) throws (1: OrderNotFoundException e),
    
    // List orders for a customer
    list<Order> getOrdersByCustomer(1: string customerId),
    
    // Process payment for an order
    bool processPayment(1: i64 orderId) throws (1: OrderNotFoundException e, 2: OrderProcessingException e),
    
    // Ship an order
    bool shipOrder(1: i64 orderId) throws (1: OrderNotFoundException e, 2: OrderProcessingException e)
}