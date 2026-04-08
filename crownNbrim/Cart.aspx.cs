using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace crownNbrim
{
    public partial class Cart : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindCart();
            }
        }

        private void BindCart()
        {
            var cart = GetCart();
            CartGridView.DataSource = cart;
            CartGridView.DataBind();

            var total = cart.Sum(i => i.Price * i.Quantity);
            CartTotalLabel.Text = total.ToString("C");
            CheckoutPanel.Visible = cart.Any();
        }

        protected void CartGridView_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "RemoveItem")
            {
                if (int.TryParse(e.CommandArgument.ToString(), out int productId))
                {
                    var cart = GetCart();
                    var item = cart.FirstOrDefault(i => i.ProductId == productId);
                    if (item != null)
                    {
                        cart.Remove(item);
                        Session["Cart"] = cart;
                        BindCart();
                    }
                }
            }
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

    public class CartItem
    {
        public int ProductId { get; set; }
        public string ProductName { get; set; }
        public decimal Price { get; set; }
        public int Quantity { get; set; }
        public decimal Total => Price * Quantity;
    }
}