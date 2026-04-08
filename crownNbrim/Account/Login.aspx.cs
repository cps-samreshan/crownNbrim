using System;
using System.Web.UI;
using crownNbrim.Services;

namespace crownNbrim.Account
{
    public partial class Login : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (AuthHelper.IsLoggedIn())
            {
                RedirectUser();
            }
        }

        protected void LoginBtn_Click(object sender, EventArgs e)
        {
            string email = EmailBox.Text.Trim();
            string password = PasswordBox.Text;

            var user = DbHelper.GetUserByEmail(email);
            if (user != null && AuthHelper.VerifyPassword(password, user.PasswordHash))
            {
                AuthHelper.SetAuthCookie(user, true);
                RedirectUser();
            }
            else
            {
                ErrorLabel.Text = "Invalid email or password.";
                ErrorLabel.Visible = true;
            }
        }

        private void RedirectUser()
        {
            if (AuthHelper.IsSeller())
            {
                Response.Redirect("~/Seller/Dashboard.aspx");
            }
            else
            {
                Response.Redirect("~/Default.aspx");
            }
        }
    }
}
