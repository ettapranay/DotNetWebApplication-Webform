using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MyWebApp1
{
    public partial class frm9Temperature : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSUBMIT_Click(object sender, EventArgs e)
        {
            int Temperature;
            Temperature = Convert.ToInt32(txtTemperature.Text);
            if (Temperature < 0)
            {
                lblMessage.Text = "Freezing weather";
                return;
            }
            if (Temperature > 0 && Temperature < 10)
            {
                lblMessage.Text = "Very Cold weather";
                return;
            }
            if (Temperature > 10 && Temperature < 20)
            {
                lblMessage.Text = "Cold weather";
                return;
            }
            if (Temperature > 20 && Temperature < 30)
            {
                lblMessage.Text = "Normal in Temp";
                return;
            }
            if (Temperature > 30 && Temperature < 40)
            {
                lblMessage.Text = " Its Hot";
                return;
            }
            if (Temperature >= 40)
            {
                lblMessage.Text = "Its Very Hot";
            }
            if (Temperature > 50)
            {
                lblMessage.Text = "Its Hot";
            }
        }
    }
}