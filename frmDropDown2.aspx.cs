using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MyWebApp1
{
    public partial class frmDropDown2 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ddlcountries.Items.Clear();
                ddlcountries.Items.Add("Japan");
                ddlcountries.Items.Add("India");
            }
        }

        protected void ddlcountries_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlcountries.SelectedItem.Text == "India")
            {
                ddlstate.Items.Clear();
                ddlstate.Items.Add("-Select City-");
                ddlstate.Items.Add("Telangana");
                ddlstate.Items.Add("delhi");
            }
            else if (ddlcountries.SelectedItem.Text == "Japan")
            {
                ddlstate.Items.Clear();
            }
        }



        protected void ddlstate_SelectedIndexChanged(object sender, EventArgs e)
        {
            //if (ddlstate.SelectedItem.Text == "Telangana")
            //{
            //    ddlcity.Items.Clear();
            //    ddlcity.Items.Add("Hyderabad");
            //    ddlcity.Items.Add("Amaravathi");
            //}
            if (ddlstate.SelectedItem.Text == "delhi")
            {
                ddlcity.Items.Clear();
                ddlcity.Items.Add("-Select City-");
                ddlcity.Items.Add("d1");
                ddlcity.Items.Add("d2");
            }
            else if (ddlstate.SelectedItem.Text=="Telangana")
            {
                ddlcity.Items.Clear();
                ddlcity.Items.Add("-Select City-");
                ddlcity.Items.Add("T1");
                ddlcity.Items.Add("T2");
            }
        }



        protected void ddlcity_SelectedIndexChanged(object sender, EventArgs e)
        {

        }
    }
}