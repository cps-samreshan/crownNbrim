using System;
using System.Collections.Generic;

namespace crownNbrim.Models
{
    public class Order
    {
        public int Id { get; set; }
        public int UserId { get; set; }
        public string OrderNumber { get; set; }
        public DateTime OrderDate { get; set; }
        public decimal TotalAmount { get; set; }
        public string Status { get; set; } // e.g., "Pending", "Processing", "Delivered"
        public List<OrderItem> Items { get; set; } = new List<OrderItem>();
        
        // Shipping Info
        public string RecipientName { get; set; }
        public string ShippingAddress { get; set; }
    }

    public class OrderItem
    {
        public int ProductId { get; set; }
        public string ProductName { get; set; }
        public decimal UnitPrice { get; set; }
        public int Quantity { get; set; }
        public decimal Total => UnitPrice * Quantity;
    }
}
