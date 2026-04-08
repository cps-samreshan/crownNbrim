using System;
using System.Linq;
using System.Web.UI;
using crownNbrim.Services;
using crownNbrim.Models;

namespace crownNbrim.Account
{
    public partial class Orders : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!AuthHelper.IsLoggedIn())
            {
                Response.Redirect("~/Account/Login.aspx?ReturnUrl=Account/Orders.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadOrders();
            }
        }

        private void LoadOrders()
        {
            var user = AuthHelper.GetCurrentUser();
            var orders = DbHelper.GetOrdersByUser(user.Id);

            OrdersRepeater.DataSource = orders;
            OrdersRepeater.DataBind();

            EmptyOrdersPlaceholder.Visible = !orders.Any();
            OrdersUpdatePanel.Update();
        }
    }
}
