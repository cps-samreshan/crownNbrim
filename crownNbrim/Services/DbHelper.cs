using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using crownNbrim.Models;
using Newtonsoft.Json;

namespace crownNbrim.Services
{
    public static class DbHelper
    {
        private static string DbPath => HttpContext.Current.Server.MapPath("~/App_Data/db.json");
        private static DataContainer _data;
        private static readonly object _lock = new object();

        private class DataContainer
        {
            public List<User> Users { get; set; } = new List<User>();
            public List<Product> Products { get; set; } = new List<Product>();
            public List<Order> Orders { get; set; } = new List<Order>();
        }

        private static void LoadData()
        {
            if (_data != null) return;

            lock (_lock)
            {
                if (_data != null) return;

                try
                {
                    if (File.Exists(DbPath))
                    {
                        string json = File.ReadAllText(DbPath);
                        _data = JsonConvert.DeserializeObject<DataContainer>(json) ?? new DataContainer();
                    }
                    else
                    {
                        _data = new DataContainer();
                        SeedData();
                        SaveDataInternal();
                    }
                }
                catch (Exception)
                {
                    _data = new DataContainer();
                }
            }
        }

        private static void SaveDataInternal()
        {
            try
            {
                string json = JsonConvert.SerializeObject(_data, Formatting.Indented);
                string dir = Path.GetDirectoryName(DbPath);
                if (!Directory.Exists(dir)) Directory.CreateDirectory(dir);
                File.WriteAllText(DbPath, json);
            }
            catch (Exception ex)
            {
                // In a real-world app, log this.
                System.Diagnostics.Debug.WriteLine("DB Save Error: " + ex.Message);
            }
        }

        private static void SaveData()
        {
            lock (_lock)
            {
                SaveDataInternal();
            }
        }

        private static void SeedData()
        {
            if (!_data.Products.Any())
            {
                _data.Products.Add(new Product { Id = 1, Name = "The Midnight Felt", Subtitle = "Stiff Brim Fedora", Description = "A masterclass in structure. Hand-blocked midnight rabbit felt with a clinical silk finish.", Price = 450, ImageUrl = "https://images.unsplash.com/photo-1514327605112-b887c0e61c0a?auto=format&fit=crop&q=80", Category = "FEDORAS", IsFeatured = true, SellerId = 0 });
                _data.Products.Add(new Product { Id = 2, Name = "Artisan Straw", Subtitle = "Woven Panama", Description = "Breezy elegance. Grade 20 Montecristi weave for the ultimate summer statement.", Price = 380, ImageUrl = "https://images.unsplash.com/photo-1575425186775-b8de9fa227e2?auto=format&fit=crop&q=80", Category = "PANAMAS", IsFeatured = true, SellerId = 0 });
            }
        }

        // --- User Methods ---
        public static List<User> GetUsers()
        {
            LoadData();
            lock (_lock) { return _data.Users.ToList(); }
        }

        public static User GetUserByEmail(string email)
        {
            return GetUsers().FirstOrDefault(u => u.Email.Equals(email, StringComparison.OrdinalIgnoreCase));
        }

        public static void AddUser(User user)
        {
            LoadData();
            lock (_lock)
            {
                user.Id = _data.Users.Any() ? _data.Users.Max(u => u.Id) + 1 : 1;
                user.CreatedDate = DateTime.Now;
                _data.Users.Add(user);
                SaveDataInternal();
            }
        }

        // --- Product Methods ---
        public static List<Product> GetProducts()
        {
            LoadData();
            lock (_lock) { return _data.Products.ToList(); }
        }

        public static List<Product> GetProductsByCategory(string category)
        {
            var products = GetProducts();
            if (string.IsNullOrEmpty(category) || category == "ALL") return products;
            return products.Where(p => p.Category.Equals(category, StringComparison.OrdinalIgnoreCase)).ToList();
        }

        public static Product GetProductById(int id)
        {
            return GetProducts().FirstOrDefault(p => p.Id == id);
        }

        public static void AddProduct(Product product)
        {
            LoadData();
            lock (_lock)
            {
                product.Id = _data.Products.Any() ? _data.Products.Max(p => p.Id) + 1 : 1;
                product.CreatedDate = DateTime.Now;
                _data.Products.Add(product);
                SaveDataInternal();
            }
        }

        public static List<Product> GetProductsBySeller(int sellerId)
        {
            return GetProducts().Where(p => p.SellerId == sellerId).ToList();
        }

        // --- Order Methods ---
        public static List<Order> GetOrders()
        {
            LoadData();
            lock (_lock) { return _data.Orders.ToList(); }
        }

        public static List<Order> GetOrdersByUser(int userId)
        {
            return GetOrders().Where(o => o.UserId == userId).OrderByDescending(o => o.OrderDate).ToList();
        }

        public static void AddOrder(Order order)
        {
            LoadData();
            lock (_lock)
            {
                order.Id = _data.Orders.Any() ? _data.Orders.Max(o => o.Id) + 1 : 1;
                order.OrderDate = DateTime.Now;
                _data.Orders.Add(order);
                SaveDataInternal();
            }
        }
    }
}
