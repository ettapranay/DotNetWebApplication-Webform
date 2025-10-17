using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MyWebApp1
{
    public partial class frmAdd : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            int FNum, SNum,Total;
            FNum = Convert.ToInt32(TxtFirstNumber.Text);
            SNum = Convert.ToInt32(TxtSecondNumber.Text);
            Total = FNum + SNum;
            TxtTotal.Text = Total.ToString();

        }
    }
}