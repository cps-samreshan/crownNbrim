using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using crownNbrim.Models;
using crownNbrim.Services;

namespace crownNbrim
{
    public partial class _Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindProducts();
            }
        }

        private void BindProducts(string category = "ALL")
        {
            var products = DbHelper.GetProductsByCategory(category);
            ProductRepeater.DataSource = products;
            ProductRepeater.DataBind();
        }

        protected void CategoryFilter_Click(object sender, EventArgs e)
        {
            LinkButton btn = (LinkButton)sender;
            string category = btn.CommandArgument;
            BindProducts(category);
            
            // Note: Since this is inside an UpdatePanel (which we will add), it will be smooth.
        }

        protected void AddToCart_Click(object sender, EventArgs e)
        {
            LinkButton btn = (LinkButton)sender;
            int productId = int.Parse(btn.CommandArgument);
            
            var product = DbHelper.GetProductById(productId);
            if (product != null)
            {
                var cart = Session["Cart"] as List<CartItem> ?? new List<CartItem>();
                var item = cart.FirstOrDefault(i => i.ProductId == productId);
                
                if (item != null)
                {
                    item.Quantity++;
                }
                else
                {
                    cart.Add(new CartItem
                    {
                        ProductId = product.Id,
                        ProductName = product.Name,
                        Price = product.Price,
                        Quantity = 1,
                        ImageUrl = product.ImageUrl
                    });
                }
                
                Session["Cart"] = cart;

                // Update Master Page UI
                var master = (SiteMaster)this.Master;
                master.UpdateCartUI();
            }
        }
    }
}