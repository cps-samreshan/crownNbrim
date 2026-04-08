using System;
using System.Web.UI;
using crownNbrim.Models;
using crownNbrim.Services;

namespace crownNbrim.Account
{
    public partial class Register : Page
    {
        private UserRole SelectedRole
        {
            get => (UserRole)(ViewState["SelectedRole"] ?? UserRole.Buyer);
            set => ViewState["SelectedRole"] = value;
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                SelectedRole = UserRole.Buyer;
                DataBind();
            }
        }

        protected void SelectRole_Click(object sender, EventArgs e)
        {
            var btn = (System.Web.UI.WebControls.LinkButton)sender;
            SelectedRole = (UserRole)Enum.Parse(typeof(UserRole), btn.CommandArgument);
            StoreNameContainer.Visible = (SelectedRole == UserRole.Seller);
            DataBind();
        }

        protected string GetRoleClass(string roleName)
        {
            bool isSelected = SelectedRole.ToString().Equals(roleName, StringComparison.OrdinalIgnoreCase);
            return isSelected 
                ? "flex-1 p-6 text-center bg-black text-white transition-all duration-200" 
                : "flex-1 p-6 text-center bg-white text-black hover:bg-[#F4F4F4] transition-all duration-200";
        }

        protected void RegisterBtn_Click(object sender, EventArgs e)
        {
            string username = UsernameBox.Text.Trim();
            string email = EmailBox.Text.Trim();
            string password = PasswordBox.Text;
            string storeName = StoreNameBox.Text.Trim();

            if (string.IsNullOrEmpty(username) || string.IsNullOrEmpty(email) || string.IsNullOrEmpty(password))
            {
                ErrorLabel.Text = "Please fill in all fields.";
                ErrorLabel.Visible = true;
                return;
            }

            if (DbHelper.GetUserByEmail(email) != null)
            {
                ErrorLabel.Text = "This email is already registered.";
                ErrorLabel.Visible = true;
                return;
            }

            var newUser = new User
            {
                Username = username,
                Email = email,
                PasswordHash = AuthHelper.HashPassword(password),
                Role = SelectedRole,
                StoreName = SelectedRole == UserRole.Seller ? storeName : null
            };

            DbHelper.AddUser(newUser);
            AuthHelper.SetAuthCookie(newUser, true);

            // Redirect based on role
            if (newUser.Role == UserRole.Seller)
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
