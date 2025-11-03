// Определение Thrift-сервиса для обработки заказов

namespace cpp order
namespace java order
namespace py order

// Типы данных для заказа
struct OrderItem {
    1: i32 product_id,
    2: string product_name,
    3: i32 quantity,
    4: double price
}

struct Order {
    1: i64 order_id,
    2: list<OrderItem> items,
    3: string customer_name,
    4: string customer_email,
    5: double total_amount,
    6: string status,
    7: i64 timestamp
}

// Исключение для ошибок сервиса
exception OrderException {
    1: string message
}

// Основной сервис для обработки заказов
service OrderService {
    // Создать новый заказ
    i64 createOrder(1: Order order) throws (1: OrderException ex),
    
    // Получить информацию о заказе по ID
    Order getOrder(1: i64 order_id) throws (1: OrderException ex),
    
    // Обновить статус заказа
    bool updateOrderStatus(1: i64 order_id, 2: string status) throws (1: OrderException ex),
    
    // Получить список всех заказов
    list<Order> getAllOrders() throws (1: OrderException ex),
    
    // Удалить заказ
    bool deleteOrder(1: i64 order_id) throws (1: OrderException ex)
}