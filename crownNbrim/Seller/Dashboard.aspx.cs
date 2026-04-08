using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using crownNbrim.Models;
using crownNbrim.Services;

namespace crownNbrim.Seller
{
    public partial class Dashboard : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!AuthHelper.IsLoggedIn() || !AuthHelper.IsSeller())
            {
                Response.Redirect("~/Account/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadDashboard();
            }
        }

        private void LoadDashboard()
        {
            var user = AuthHelper.GetCurrentUser();
            StoreNameLabel.Text = !string.IsNullOrEmpty(user.StoreName) ? user.StoreName : user.Username + "'s Studio";
            
            var products = DbHelper.GetProductsBySeller(user.Id);
            TotalListingsLabel.Text = products.Count.ToString();

            InventoryRepeater.DataSource = products;
            InventoryRepeater.DataBind();

            EmptyInventoryPlaceholder.Visible = !products.Any();
            InventoryUpdatePanel.Update();
        }

        protected void SaveHatBtn_Click(object sender, EventArgs e)
        {
            var user = AuthHelper.GetCurrentUser();
            
            if (decimal.TryParse(NewHatPrice.Text, out decimal price))
            {
                var newProduct = new Product
                {
                    Name = NewHatName.Text.Trim(),
                    Price = price,
                    Category = NewHatCategory.SelectedValue,
                    ImageUrl = !string.IsNullOrEmpty(NewHatImage.Text) ? NewHatImage.Text : "https://images.unsplash.com/photo-1572307480813-ce42018846c0?auto=format&fit=crop&q=80",
                    Description = NewHatDescription.Text.Trim(),
                    Subtitle = "Bespoke " + NewHatCategory.SelectedValue,
                    SellerId = user.Id,
                    IsFeatured = false
                };

                DbHelper.AddProduct(newProduct);
                
                // Clear form
                NewHatName.Text = "";
                NewHatPrice.Text = "";
                NewHatImage.Text = "";
                NewHatDescription.Text = "";

                // Refresh UI
                LoadDashboard();
                
                // Close modal via script
                ScriptManager.RegisterStartupScript(this, GetType(), "CloseModal", "closeAddProductModal();", true);
            }
        }
    }
}
