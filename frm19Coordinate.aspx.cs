using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MyWebApp1
{
    public partial class frm19Coordinate : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSUBMIT_Click(object sender, EventArgs e)
        {
            int XCoordinate, YCoordinate;
            XCoordinate = Convert.ToInt32(txtXCoordinate.Text);
            YCoordinate = Convert.ToInt32(txtYCoordinate.Text);
            if (XCoordinate > 0 && YCoordinate > 0)
            {
                lblMessage.Text = "Lies In The First Coordinate";
                return;
            }
            if (XCoordinate > 0 && YCoordinate < 0)
            {
                lblMessage.Text = "Lies In The Second Coordinate";
                return;
            }
            if (XCoordinate < 0 && YCoordinate < 0)
            {
                lblMessage.Text = "Lies In The Third Coordinate";
                return;
            }
            if (XCoordinate < 0 && YCoordinate > 0)
            {
                lblMessage.Text = "Lies In The Fourth Coordinate";
            }
        }
    }
}