using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MyWebApp1
{
    public partial class frmCheckBoxColors : System.Web.UI.Page
    {
        

        protected void btnSelect_Click(object sender, EventArgs e)
        {
            var message = "";
            if (chkRed.Checked == true)
            { 
                message=chkRed.Text+" ";
            }

            if (chkGreen.Checked == true)
            {
                //message = message+chkGreen.Text +" ";
                message = chkGreen.Text + " ";
            }

            if (chkBlue.Checked == true)
            {
               // message = message+chkBlue.Text + " ";
                message += chkBlue.Text + " ";
            }

            lblmessage.Text = "Selected color:"+""+message;

        }
    }
}