using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MyWebApp1
{
    public partial class frmForandForEachloop : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            int total = 0;
            int i = 0;
            int lv = 0;
            lv= int.Parse(txtlv.Text);
            //for (i = 1; i <= lv; i++)
            //{
            //    total=total+i;

            //}
            while(i<=lv)
            {
                total=total+i;
                i++;
            }
            lblResult.Text = total.ToString();

        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            foreach (ListItem li in ddlCities.Items)
            {
                if (li.Text.ToUpper() == txtcity.Text.Trim().ToUpper())
                {
                    lblFound.Text = "Found";
                    break;
                }
                else
                {
                    lblFound.Text = "Not Found";
                }
            }
        }

        protected void btnCalculate_Click(object sender, EventArgs e)
        {
            // i = 0;
            //int no= 0;
            int number = int.Parse(txtNumber.Text);
            for(int i=1;i<=10;i++)
            {
                lblCalculate.Text += number + "*" + i +"="+ number * i  +"<br/>";
            }
            
        }
    }
}