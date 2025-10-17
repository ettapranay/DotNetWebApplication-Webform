using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MyWebApp1
{
    public partial class frm6ProfitandLoss : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnCheck_Click1(object sender, EventArgs e)
        {
            double CostPrice, sellingPrice, total;
            CostPrice = Convert.ToDouble(txtCostprice.Text);
            sellingPrice = Convert.ToDouble(txtSellingprice.Text);

            total = CostPrice - sellingPrice;
            if (sellingPrice > CostPrice)
            {
                lblMessage.Text = "Profit on the product is  :" + total;
                return;
            }
            if (sellingPrice < CostPrice)
            {
                lblMessage.Text = "loss on the product is  :" + total;
                return;
            }
            else
            {
                lblMessage.Text = "NO Profit NO Loss" + total;
            }
        }

    }
    }