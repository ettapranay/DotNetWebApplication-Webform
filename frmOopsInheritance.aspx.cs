using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using myCalc;
namespace MyWebApp1
{
    public partial class frmOopsInheritance : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if(!IsPostBack)
            { 
                showValue();
                Subtraction();
            }
        }

        public void showValue()
        {
            Class1 mc = new Class1();
            int p = mc.AddNumbers(30, 40);
            //decimal a = mc.subtract();
            Response.Write(p);
        }
        protected void Subtraction()
            { 
            Calculations ob = new Calculations();
            decimal a = ob.subtract(32.22m, 22.11m);
            decimal b = ob.division(10.1m,10m);
            Response.Write(a+"<br>"+b);
                }


    }

    public  class Calculations : Class1
    { 
        public decimal subtract(decimal a, decimal b)
        {
            return a - b; 
        }

        public decimal division(decimal a, decimal b)
        { 
            return a / b; 
        }
    }
}