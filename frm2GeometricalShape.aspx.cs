using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MyWebApp1
{
    public partial class frmGeometricalShape : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnsubmit_Click(object sender, EventArgs e)
        {
         
            double side, RectangleLength, RectangleBreadth, TriangleLength, TriangleBreadth, radius;
            double AreaSquare, AreaRectangle, Areatriangle, AreaCircle;

            if (rdbSquare.Checked == true)
            {
                side = Convert.ToDouble(txtside.Text);
                AreaSquare = 4 * side;

                lblmessage.Text = "The Area of Square is " + AreaSquare;
                txtside.Text = "";
            }

            if (rdbRectangle.Checked == true)
            {
                RectangleLength = Convert.ToDouble(txtlength.Text);
                RectangleBreadth = Convert.ToDouble(txtbreadth.Text);
                AreaRectangle = RectangleLength * RectangleBreadth;

                lblmessage.Text = "The Area of Rectangle is " + AreaRectangle;
                txtlength.Text = "";
                txtbreadth.Text = "";
            }

            if (rdbTriangle.Checked == true)
            {
                TriangleLength = Convert.ToDouble(txtlen.Text);
                TriangleBreadth = Convert.ToDouble(txtbread.Text);
                Areatriangle = 0.5 * (TriangleLength * TriangleBreadth);

                lblmessage.Text = "The Area of Triangle is " + Areatriangle;
                txtlen.Text = "";
                txtbread.Text = "";
            }

            if (rdbCircle.Checked == true)
            {
                radius = Convert.ToDouble(txtradius.Text);
                AreaCircle = Math.PI * (radius * radius);


                lblmessage.Text = "The Area of Circle is " + AreaCircle;
                txtradius.Text = "";
            }
        }
    }
}
