using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using crownNbrim.Models;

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

            var total = cart.Sum(i => i.Total);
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
                        
                        // Update Master Page UI as well
                        var master = (SiteMaster)this.Master;
                        master.UpdateCartUI();
                        
                        BindCart();
                    }
                }
            }
        }

        private List<CartItem> GetCart()
        {
            return Session["Cart"] as List<CartItem> ?? new List<CartItem>();
        }
    }
}