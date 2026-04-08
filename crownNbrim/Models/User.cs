using System;

namespace crownNbrim.Models
{
    public enum UserRole
    {
        Buyer,
        Seller
    }

    public class User
    {
        public int Id { get; set; }
        public string Username { get; set; }
        public string Email { get; set; }
        public string PasswordHash { get; set; }
        public UserRole Role { get; set; }
        public string StoreName { get; set; } // Only for Sellers
        public DateTime CreatedDate { get; set; }
    }
}
