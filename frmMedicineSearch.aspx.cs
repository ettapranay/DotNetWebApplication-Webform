using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;

namespace MyWebApp1
{
    public partial class WebForm14 : System.Web.UI.Page
    {
        string strcon = ConfigurationManager.ConnectionStrings["myconstr"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                GetMedicineSearchData();
            }
        }
        private void GetMedicineSearchData()
        {
            SqlConnection con = new SqlConnection(strcon);
            SqlCommand cmd = new SqlCommand("GetMedicineSearchList", con);
            cmd.CommandType = CommandType.StoredProcedure;
            try
            {
                con.Open();
                SqlDataReader rdr = cmd.ExecuteReader();
                if (rdr.HasRows)
                {
                    while (rdr.Read())
                    {
                        //ddlClass.Items.Clear();
                        ddlMedicine.Items.Add(new ListItem(rdr["MedicineName"].ToString(), rdr["MedicineID"].ToString()));
                    }
                    if (ddlMedicine.Items.Count > 1)
                    {
                        ddlMedicine.Items.Insert(0, new ListItem("--Select--"));
                    }
                    if (ddlMedicine.Items.Count >= 1)
                    {
                        ddlMedicine.SelectedIndex = 0;
                    }

                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error in getting data." + ex.Message;
            }
            finally
            {
                if (con.State == ConnectionState.Open)
                {
                    con.Close();
                }
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            string str = txtMedicineName.Text.Trim();
            if (str == null || str == "")
            {
                lblMessage.Text = "Enter valid Medicine Name";
                return;
            }

            foreach (ListItem li in ddlMedicine.Items)
            {
                if (li.Text.ToString().ToUpper() == txtMedicineName.Text.Trim().ToUpper())
                {
                    lblMessage.Text = "Medicine Found";
                    break;
                }
                else
                {
                    lblMessage.Text = "Medicine Not Found";
                    break;
                }
            }
        }
    }
}