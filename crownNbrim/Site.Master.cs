using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using crownNbrim.Models;
using crownNbrim.Services;

namespace crownNbrim
{
    public partial class SiteMaster : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                UpdateCartUI();
                UpdateNavUI();
            }
        }

        public void UpdateNavUI()
        {
            var user = AuthHelper.GetCurrentUser();
            if (user != null)
            {
                GuestNav.Visible = false;
                UserNav.Visible = true;
                NavUsername.Text = user.Username;
                SellerNav.Visible = (user.Role == UserRole.Seller);
            }
            else
            {
                GuestNav.Visible = true;
                UserNav.Visible = false;
            }
            UpdatePanelNav.Update();
        }

        public void UpdateCartUI()
        {
            var cart = Session["Cart"] as List<CartItem> ?? new List<CartItem>();
            
            // Update Repeater
            CartRepeater.DataSource = cart;
            CartRepeater.DataBind();

            // Update Labels
            int count = cart.Sum(i => i.Quantity);
            BagCountLiteral.Text = count.ToString();
            BagBadge.Visible = count > 0;
            
            decimal total = cart.Sum(i => i.Total);
            SubtotalLiteral.Text = total.ToString("C");

            EmptyCartPlaceholder.Visible = !cart.Any();

            // Notify UpdatePanels
            UpdatePanelBag.Update();
            UpdatePanelCartItems.Update();
            UpdatePanelSummary.Update();

            // Also keep Nav in sync
            UpdateNavUI();
        }

        protected void Logout_Click(object sender, EventArgs e)
        {
            AuthHelper.Logout();
            Response.Redirect("~/Default.aspx");
        }
    }
}