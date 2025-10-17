using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MyWebApp1
{
    public partial class frmOops : System.Web.UI.Page
    {

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                showMyName();
                callOut();
            }
        }
        protected void showMyName()
        {
            Debug.WriteLine("my name is Pranay");
            showYourName();
        }
        protected void showYourName()
        {
            Debug.WriteLine("hello....");

        }
        private void callOut()
        {
            vehicle v = new vehicle();
            v.showVehicle();
        }

    }
    public class vehicle
    {
        public string strBrand;
        public void showVehicle()
        {
            Debug.WriteLine("this is a vehicle class");
            Debug.WriteLine("the brand is:", strBrand);
        }
        public void setBrand(string strName)
        {
            strBrand = strName;
        }
        public string getBrand()
        {
            return strBrand;
        }
    }

}

