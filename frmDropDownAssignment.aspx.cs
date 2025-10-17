using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MyWebApp1
{
    public partial class frmDropDownAssignment : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSET_Click(object sender, EventArgs e)
        {
            //if(ddlCapitals.Items.Contains (new ListItem  ( txtCapital.Text)))
            //{
            //    int i;
            //    i = ddlCapitals.Items.IndexOf(new ListItem(txtCapital.Text));
            //    ddlCapitals.SelectedIndex = i;

            //}
            //else
            //{
            //    lblmsg.Text = "The city" + txtCapital.Text + "Not found";


            //}
            int index=Convert.ToInt32(txtCapital.Text);
            if (index>=0 && index <= ddlCapitals.Items.Count)
            {

                ddlCapitals.SelectedIndex = index;
                string selectedText = ddlCapitals.SelectedItem.Text;
               
                lblmsg.Text = "The selected index is " + index+ " and the city is "+ selectedText;
            }
            else
            {
                lblmsg.Text = "invalid index not found in dropdown";
            }
        }

        protected void btnDone_Click(object sender, EventArgs e)
        {
            lblitemveg.Text=ddlvegetables.SelectedItem.Text;
            lblnoveg.Text=(ddlvegetables.SelectedIndex+1).ToString();

            lblitemfruits.Text=ddlfruits.SelectedItem.Text;
            lblnofruits.Text=(ddlfruits.SelectedIndex+1).ToString();

            lblitemflowers.Text=ddlflowers.SelectedItem.Text;
            lblnoflowers.Text=(ddlflowers.SelectedIndex+1).ToString();  
        }
    }
}