using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MyWebApp1
{
    public partial class frm17Height : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSUBMIT_Click(object sender, EventArgs e)
        {
            Double Height;
            Height = Convert.ToDouble(txtHeight.Text);
            if (Height >= 120 && Height <= 130)
            {
                lblMessage.Text = "The Person Is Dwarfism";
                return;
            }
            if (Height > 130 && Height <= 145)
            {
                lblMessage.Text = " The Person Is Short stature";
                return;
            }
            if (Height > 145 && Height <= 175)
            {
                lblMessage.Text = " The Person Is Average height";
                return;
            }
            if (Height > 175 && Height <= 190)
            {
                lblMessage.Text = "The Person Is Tall stature";
                return;
            }
            if (Height > 190 && Height <= 205)
            {
                lblMessage.Text = "The Person Is Very tall stature";
                return;
            }
            if (Height > 205)
            {
                lblMessage.Text = "Exceptionally tall stature";
            }
        }
    }
}