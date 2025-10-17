using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MyWebApp1
{
    public partial class WebForm6 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            int Value;

            Value = ddlcourse.SelectedIndex;

            if (Value == 0)
            {
                lblfee.Text = "select Correct option ";
                return;
            }
            else if (Value == 1)
            {
                lblfee.Text ="40000";
                return;
            }
            else if(Value == 2) 
            {
                lblfee.Text ="50000";
                return;
            }
        
    
        }
    }
}