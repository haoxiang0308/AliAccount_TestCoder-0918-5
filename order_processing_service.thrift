// Определение сервиса Thrift для обработки заказов

// Структура для представления товара
struct Item {
    1: i32 id,
    2: string name,
    3: double price,
    4: i32 quantity
}

// Структура для представления заказа
struct Order {
    1: i32 order_id,
    2: list<Item> items,
    3: string customer_name,
    4: string customer_email,
    5: string shipping_address,
    6: double total_amount,
    7: string status
}

// Исключение для ошибок при обработке заказов
exception OrderException {
    1: string message
}

// Сервис для обработки заказов
service OrderService {
    // Создать новый заказ
    Order create_order(1: list<Item> items, 2: string customer_name, 3: string customer_email, 4: string shipping_address) throws (1: OrderException ex),
    
    // Получить информацию о заказе по ID
    Order get_order(1: i32 order_id) throws (1: OrderException ex),
    
    // Обновить статус заказа
    void update_order_status(1: i32 order_id, 2: string status) throws (1: OrderException ex),
    
    // Получить все заказы клиента
    list<Order> get_customer_orders(1: string customer_email) throws (1: OrderException ex),
    
    // Отменить заказ
    void cancel_order(1: i32 order_id) throws (1: OrderException ex)
}