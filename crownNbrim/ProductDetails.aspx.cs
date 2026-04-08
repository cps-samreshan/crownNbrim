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
    public partial class ProductDetails : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (int.TryParse(Request.QueryString["id"], out int productId))
                {
                    LoadProduct(productId);
                }
                else
                {
                    Response.Redirect("~/");
                }
            }
        }

        private void LoadProduct(int id)
        {
            var product = DbHelper.GetProductById(id);
            if (product != null)
            {
                ProductNameLabel.Text = product.Name;
                ProductSubtitleLabel.Text = product.Subtitle;
                ProductPriceLabel.Text = product.Price.ToString("C");
                ProductDescriptionLiteral.Text = product.Description;
                ProductImage.ImageUrl = product.ImageUrl;
                CategoryLabel.Text = product.Category;
                AddToCartBtn.CommandArgument = product.Id.ToString();
                
                Page.Title = product.Name + " - Crown & Brim";
            }
            else
            {
                Response.Redirect("~/");
            }
        }

        protected void AddToCart_Click(object sender, EventArgs e)
        {
            if (int.TryParse(AddToCartBtn.CommandArgument, out int productId))
            {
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

                    // Update UI via Master
                    var master = (SiteMaster)this.Master;
                    master.UpdateCartUI();
                    
                    // Trigger client-side feedback
                    ScriptManager.RegisterStartupScript(this, GetType(), "added", "showAddedFeedback()", true);
                }
            }
        }
    }
}
