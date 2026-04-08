using System;
using System.Web.UI;

namespace crownNbrim
{
    public partial class CustomHat : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void SubmitInquiry_Click(object sender, EventArgs e)
        {
            // Mock submission
            InquiryFormPanel.Visible = false;
            SuccessPanel.Visible = true;
        }
    }
}
