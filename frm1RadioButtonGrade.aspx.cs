using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MyWebApp1
{
    public partial class frmRadioButtonGrade : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            lblMessage.Text = "";

            if (rdbExcellent.Checked==true)
            {
                lblMessage.Text = "Excellent";
            }
            else if (rdbVeryGood.Checked==true)
            {
                lblMessage.Text = "Very Good";
            }
            else if (rdbGood.Checked == true)
            {
                lblMessage.Text = "Good";
            }
            else if (rdbAverage.Checked == true)
            {
                lblMessage.Text = "Average";
            }
            else if (rdbFail.Checked == true)
            {
                lblMessage.Text = "Fail";
            }


            if (!string.IsNullOrEmpty(lblMessage.Text))
            {
                lblMessage.Text = "You have chosen: " + lblMessage.Text;
            }
            else
            {
                lblMessage.Text = "No option selected.";
            }
        }
    }
}