using System;

namespace crownNbrim.Models
{
    public class Product
    {
        public int Id { get; set; }
        public string Name { get; set; }
        public string Description { get; set; }
        public decimal Price { get; set; }
        public string ImageUrl { get; set; }
        public string Category { get; set; }
        public string Subtitle { get; set; }
        public bool IsFeatured { get; set; }
        public int SellerId { get; set; } // Track who listed this hat
        public DateTime CreatedDate { get; set; }
    }
}
