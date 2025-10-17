using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.EnterpriseServices;
using System.Net.NetworkInformation;
using System.Xml.Linq;
using System.Globalization;

namespace MyWebApp1
{
    public partial class WebForm11 : System.Web.UI.Page
    {
        string strcon = ConfigurationManager.ConnectionStrings["myconstr"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                GetStandardsData();
                GetSectionsData();

            }
           
        }

        private void GetStandardsData()
        {
            SqlConnection con = new SqlConnection(strcon);
            SqlCommand cmd = new SqlCommand("GetStandardLists",con);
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
                        ddlClass.Items.Add(new ListItem( rdr["StandardName"].ToString(), rdr["Code"].ToString()));
                    }
                    if (ddlClass.Items.Count > 1) 
                    {
                        ddlClass.Items.Insert(0, new ListItem("--Select--"));
                    }
                    if(ddlClass.Items.Count >= 1)
                    {
                        ddlClass.SelectedIndex = 0;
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

        private void GetSectionsData()
        {
            SqlConnection con = new SqlConnection(strcon);
            SqlCommand cmd = new SqlCommand("GetSectionLists", con);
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
                        ddlSection.Items.Add(new ListItem( rdr["Section"].ToString(), rdr["Code"].ToString()));
                    }
                    if (ddlSection.Items.Count > 1)
                    {
                        ddlSection.Items.Insert(0, new ListItem("--Select--"));
                    }
                    if (ddlSection.Items.Count >= 1)
                    {
                        ddlSection.SelectedIndex = 0;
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



        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            TextInfo ti = CultureInfo.CurrentCulture.TextInfo;
            txtName.Text = ti.ToTitleCase(txtName.Text.ToLower());

            char[] nme = { ' ', ',', '.', '!' };
            string[] firstnames = txtName.Text.Split(nme, StringSplitOptions.RemoveEmptyEntries);
            txtName.Text = " ";
            foreach (string name in firstnames)
            {
                txtName.Text += name + " ";
            }
            txtName.Text = txtName.Text.Trim();


            TextInfo til = CultureInfo.CurrentCulture.TextInfo;

           txtFather.Text = til.ToTitleCase(txtFather.Text.ToLower());

            char[] nm = { ' ', ',', '.', '!' };
            string[] Fathernames = txtFather.Text.Split(nm, StringSplitOptions.RemoveEmptyEntries);
            txtFather.Text = " ";
            foreach (string name in Fathernames)
            {
                txtFather.Text += name + " ";
            }
            txtFather.Text = txtFather.Text.Trim();


            //TextInfo ad = CultureInfo.CurrentCulture.TextInfo;

            //txtAdmissionNo.Text = ad.ToTitleCase(txtAdmissionNo.Text.ToLower());

            //char[] adm = { ' ', ',', '.', '!' };
            //string[] admission = txtAdmissionNo.Text.Split(adm, StringSplitOptions.RemoveEmptyEntries);
            //txtAdmissionNo.Text = " ";
            //foreach (string name in admission)
            //{
            //    txtAdmissionNo.Text += name + " ";
            //}
            //txtAdmissionNo.Text = txtAdmissionNo.Text.Trim();

            SqlConnection con = new SqlConnection(strcon);
            SqlCommand cmd = new SqlCommand("InsertStudentAdmission");
            cmd.Connection = con;
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.CommandText = "InsertStudentAdmission";
            cmd.Parameters.AddWithValue("@AdmissionNo", txtAdmissionNo.Text.Trim());
            cmd.Parameters.AddWithValue("@Name", txtName.Text.Trim());
            cmd.Parameters.AddWithValue("@Father", txtFather.Text.Trim());
            cmd.Parameters.AddWithValue("@Class", ddlClass.SelectedValue);
            cmd.Parameters.AddWithValue("@Section", ddlSection.SelectedValue);
            cmd.Parameters.AddWithValue("@JoinDate", txtDate.Text.Trim());
            try
            {
                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
                lblMessage.Text = "Done!";
            }
            catch (Exception ex)
            {
                lblMessage.Text = "error in the page.";
                lblMessage.Text = "error " + ex.Message;
                //con.close();
            }
            finally
            {
                if (con.State == ConnectionState.Open)
                {
                    con.Close();
                }
            }
        }

        protected void btnGet_Click(object sender, EventArgs e)
        {
            string str = txtAdmissionNo.Text.Trim();
            if (str == null || str == "")
            {
                lblMessage.Text = "Enter valid ID";
                return;
            }

            SqlConnection con = new SqlConnection(strcon);
            SqlCommand cmd = new SqlCommand("GetStudentAdmission");
            cmd.Connection = con;
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@AdmissionNo", txtAdmissionNo.Text.Trim());
            try
            {
                con.Open();
                //SqlDataReader rdr = cmd.ExecuteReader();
                SqlDataReader rdr = cmd.ExecuteReader();
                if (rdr.HasRows)
                {
                    rdr.Read();
                    txtName.Text = rdr["Name"].ToString();
                    txtFather.Text = rdr["Father"].ToString();
                    ddlClass.SelectedIndex = ddlClass.Items.IndexOf(new ListItem(rdr["Class"].ToString()));
                    ddlSection.SelectedIndex = ddlSection.Items.IndexOf(new ListItem(rdr["Section"].ToString()));
                    txtDate.Text = Convert.ToDateTime(rdr["JoinDate"].ToString()).ToString("yyyy-MM-dd");
                    lblMessage.Text = "Success! Data Found";

                }
                else
                {
                    lblMessage.Text = "Data Not Found";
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

        protected void btnClear_Click(object sender, EventArgs e)
        {
            txtAdmissionNo.Text = "";
            txtName.Text = "";
            txtFather.Text = "";
            if (ddlClass.Items.Count > 1)
            {
                ddlClass.SelectedIndex = 0;
            }
            if (ddlSection.Items.Count > 1)
            {
                ddlSection.SelectedIndex = 0;
            }
            txtDate.Text = "";
            lblMessage.Text = "";
        }
    }
}