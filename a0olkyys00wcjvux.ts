/**
 * 订单状态枚举
 */
export enum OrderStatus {
  /**
   * 待支付 - 用户已下单但尚未完成支付
   */
  PENDING_PAYMENT = 'PENDING_PAYMENT',
  
  /**
   * 已支付 - 用户已完成支付，等待发货
   */
  PAID = 'PAID',
  
  /**
   * 已发货 - 商家已发货，商品在配送途中
   */
  SHIPPED = 'SHIPPED',
  
  /**
   * 已收货 - 用户已签收商品
   */
  DELIVERED = 'DELIVERED',
  
  /**
   * 已取消 - 订单被用户或系统取消
   */
  CANCELLED = 'CANCELLED',
  
  /**
   * 已退款 - 订单已完成退款流程
   */
  REFUNDED = 'REFUNDED',
  
  /**
   * 已完成 - 订单完成且无售后问题
   */
  COMPLETED = 'COMPLETED'
}