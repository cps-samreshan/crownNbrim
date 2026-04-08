using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;

namespace crownNbrim
{
    public partial class Checkout : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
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
                Response.Redirect("Cart.aspx");
                return;
            }

            var totalItems = cart.Sum(i => i.Quantity);
            var orderTotal = cart.Sum(i => i.Price * i.Quantity);

            TotalItemsLabel.Text = totalItems.ToString();
            OrderTotalLabel.Text = orderTotal.ToString("C");
        }

        protected void ConfirmOrderBtn_Click(object sender, EventArgs e)
        {
            // Payment Gateway logic can go here.

            var orderNumber = new Random().Next(100000, 999999).ToString();
            OrderNumberLabel.Text = orderNumber;

            Session["Cart"] = new List<CartItem>(); // Clear cart
            CheckoutFormPanel.Visible = false;
            OrderSuccessPanel.Visible = true;
        }

        private List<CartItem> GetCart()
        {
            if (Session["Cart"] == null)
            {
                Session["Cart"] = new List<CartItem>();
            }
            return (List<CartItem>)Session["Cart"];
        }
    }
}