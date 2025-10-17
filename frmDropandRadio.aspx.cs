using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MyWebApp1
{
    public partial class frmDropandRadio : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

       

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            lblContinents.Text="Ans: "+chkAfrica.Text+" "+chkAsia.Text+" "+chkAustralia.Text;

            lblPrime.Text = "Ans: " + chk2.Text + " " + chk5.Text;

            lbllanguages.Text="Ans: "+chkJava.Text+" "+chkPython.Text+" "+chkSQL.Text;

            lblSystem.Text="Ans: "+chkStomach.Text+" "+chkliver.Text;

            lblGeometry.Text="Ans: "+chkRectangle.Text+" "+chkTriangle.Text+" "+chkCircle.Text;

            lblSolar.Text = "Ans: " + rbJupiter.Text;

            lblCapital.Text = "Ans: " + rbParis.Text;

            lblWater.Text="Ans: "+rbH2O.Text;

            int ctr = 0;

            if(chkAfrica.Checked && chkAsia.Checked && chkAustralia.Checked)
            {
                ctr++;
            }
            if(chk2.Checked && chk5.Checked)
            {  
                ctr++;
            }
            if(chkJava.Checked && chkPython.Checked && chkSQL.Checked)
                {  ctr++; }
            if(chkStomach.Checked && chkliver.Checked)
                { ctr++; }
            if(chkRectangle.Checked && chkTriangle.Checked && chkCircle.Checked)
                { ctr++; }
            if(rbJupiter.Checked)
                { ctr++; }
            if(rbParis.Checked)
                { ctr++; }
            if(rbH2O.Checked)
                { ctr++; }
            if(ddlOcean.SelectedItem.Text=="Pacific Ocean")
                { ctr++; }
            if(ddlOcean.SelectedItem.Text=="43")
            { ctr++; }

            lbltotal.Text=ctr.ToString();
        }

        protected void ddlOcean_SelectedIndexChanged(object sender, EventArgs e)
        {
            if(ddlOcean.SelectedItem.Text =="Indian Ocean")
            {
                lblmsgOcean.Text = "Indian Ocean";
            }
            else if(ddlOcean.SelectedItem.Text == "Pacific Ocean")
            {
                lblmsgOcean.Text = "Pacific Ocean";
            }
            else if (ddlOcean.SelectedItem.Text == "Atlantic Ocean")
            {
                lblmsgOcean.Text = "Atlantic Ocean";
            }
            else if (ddlOcean.SelectedItem.Text == "Southern Ocean")
            {
                lblmsgOcean.Text = "Southern Ocean";
            }

        }
        protected void ddlSum_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlSum.SelectedItem.Text == "43")
            {
                lblmsgSum.Text = "43";
            }
            else if (ddlSum.SelectedItem.Text == "45")
            {
                lblmsgSum.Text = "45";
                
            }
            else if (ddlSum.SelectedItem.Text == "53")
            {
                lblmsgSum.Text = "53";
            }
            else if (ddlSum.SelectedItem.Text == "38")
            {
                lblmsgSum.Text = "38";
            }
        }
        protected void btnOcean_Click(object sender, EventArgs e)
        {
        //    ddlOcean.Items.Clear();
        //    ddlOcean.Items.Add("Atlantic Ocean");
        //    ddlOcean.Items.Add("Indian Ocean");
        //    ddlOcean.Items.Add("Southern Ocean");
        //    ddlOcean.Items.Add("Pacific Ocean");

        //    if (ddlOcean.Items.Count > 1)
        //    {
        //        ddlOcean.Items.Insert(0, "select");
        //    }
        //    if (ddlOcean.Items.Count > 0)
        //    {
        //        ddlOcean.SelectedIndex = 0;
        //    }
         //  lblmsgOcean.Text = ddlOcean.SelectedItem.Text;
        }

        //protected void btnNumbers_Click(object sender, EventArgs e)
        //{
        //    ddlSum.Items.Clear();
        //    ddlSum.Items.Add("43");
        //    ddlSum.Items.Add("45");
        //    ddlSum.Items.Add("53");
        //    ddlSum.Items.Add("38");

        //    if (ddlSum.Items.Count > 1)
        //    {
        //        ddlSum.Items.Insert(0, "select");
        //    }
        //    if (ddlSum.Items.Count > 0)
        //    {
        //        ddlSum.SelectedIndex = 0;
        //    }
        //}

       
    }
}