using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using crownNbrim.Models;
using crownNbrim.Services;

namespace crownNbrim
{
    public partial class Checkout : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!AuthHelper.IsLoggedIn())
            {
                Response.Redirect("~/Account/Login.aspx?ReturnUrl=Checkout.aspx");
                return;
            }

            if (!IsPostBack)
            {
                BindCheckoutSummary();
            }
        }

        private void BindCheckoutSummary()
        {
            var cart = GetCart();
            if (!cart.Any())
            {
                Response.Redirect("~/Cart.aspx");
                return;
            }

            OrderItemsRepeater.DataSource = cart;
            OrderItemsRepeater.DataBind();
            TotalLabel.Text = cart.Sum(i => i.Total).ToString("C");
        }

        protected void PlaceOrderBtn_Click(object sender, EventArgs e)
        {
            var cart = GetCart();
            var user = AuthHelper.GetCurrentUser();

            if (!cart.Any() || user == null) return;

            // Robustness: Server-side check for name and address
            if (string.IsNullOrWhiteSpace(NameBox.Text) || string.IsNullOrWhiteSpace(AddressBox.Text))
            {
                // In a real app, show a validation message
                return;
            }

            string orderNumber = "CB-" + new Random().Next(100000, 999999);
            
            var newOrder = new Order
            {
                UserId = user.Id,
                OrderNumber = orderNumber,
                OrderDate = DateTime.Now,
                TotalAmount = cart.Sum(i => i.Total),
                Status = "Pending Approval",
                RecipientName = NameBox.Text.Trim(),
                ShippingAddress = AddressBox.Text.Trim(),
                Items = cart.Select(c => new OrderItem
                {
                    ProductId = c.ProductId,
                    ProductName = c.ProductName,
                    UnitPrice = c.Price,
                    Quantity = c.Quantity
                }).ToList()
            };

            // Save to Persistent Storage
            DbHelper.AddOrder(newOrder);

            // Clear Cart
            Session["Cart"] = new List<CartItem>();
            
            OrderNumberLiteral.Text = orderNumber;
            CheckoutFormPanel.Visible = false;
            OrderSuccessPanel.Visible = true;

            // Force update UI elements
            var master = (SiteMaster)this.Master;
            master.UpdateCartUI();
        }

        private List<CartItem> GetCart()
        {
            return Session["Cart"] as List<CartItem> ?? new List<CartItem>();
        }
    }
}