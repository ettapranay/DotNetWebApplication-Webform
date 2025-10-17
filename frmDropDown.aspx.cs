using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MyWebApp1
{
    public partial class frmDropDown : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }



        protected void btnIndex_Click(object sender, EventArgs e)
        {
            lblmessage.Text = ddllist.SelectedIndex.ToString();
        }

        protected void btnValue_Click(object sender, EventArgs e)
        {
            lblmessage.Text = ddllist.SelectedValue.ToString();
        }

        protected void btnItem_Click(object sender, EventArgs e)
        {
            lblmessage.Text = ddllist.SelectedItem.ToString();
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            ddllist.Items.Add("English");
            ddllist.Items.Add("Math");
            lblmessage.Text = "Added item:"+ddllist.SelectedValue.ToString();
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            ddllist.Items.Clear();
            //lblmessage.Text = ;
        }

        protected void ddllist_SelectedIndexChanged(object sender, EventArgs e)
        {
            ddllist.Items.Add("science");
            ddllist.Items.Add("social");
        }
    }
}