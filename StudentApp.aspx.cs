using System;
using System.Collections.Generic;
using System.Globalization;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;
using System.Data;
using System.Data.SqlClient;
using System.Diagnostics.Eventing.Reader;

namespace MyWebApp1
{
    public partial class WebForm5 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }


        protected void btnSubmit_Click1(object sender, EventArgs e)
        {

            TextInfo ti = CultureInfo.CurrentCulture.TextInfo;
            txtFirstName.Text = ti.ToTitleCase(txtFirstName.Text.ToLower());

            char[] nme = { ' ', ',', '.', '!' };
            string[] firstnames = txtFirstName.Text.Split(nme, StringSplitOptions.RemoveEmptyEntries);
            txtFirstName.Text = " ";
            foreach (string name in firstnames)
            {
                txtFirstName.Text += name + " ";
            }
            txtFirstName.Text = txtFirstName.Text.Trim();



            TextInfo til = CultureInfo.CurrentCulture.TextInfo;

            txtLastName.Text = til.ToTitleCase(txtLastName.Text.ToLower());

            char[] nm = { ' ', ',', '.', '!' };
            string[] Lastnames = txtLastName.Text.Split(nm, StringSplitOptions.RemoveEmptyEntries);
            txtLastName.Text = " ";
            foreach (string name in Lastnames)
            {
                txtLastName.Text += name + " ";
            }
            txtLastName.Text = txtLastName.Text.Trim();



            TextInfo educ = CultureInfo.CurrentCulture.TextInfo;

            txtEducation.Text = educ.ToTitleCase(txtEducation.Text.ToLower());

            char[] edu = { ' ', ',', '.', '!' };
            string[] education = txtEducation.Text.Split(edu, StringSplitOptions.RemoveEmptyEntries);
            txtEducation.Text = " ";
            foreach (string educationname in education)
            {
                txtEducation.Text += educationname + " ";
            }
            txtEducation.Text = txtEducation.Text.Trim();



            TextInfo ad1 = CultureInfo.CurrentCulture.TextInfo;

            txtAddress1.Text = ad1.ToTitleCase(txtAddress1.Text.ToLower());

            char[] add1 = { ' ', '!' };
            string[] address1 = txtAddress1.Text.Split(add1, StringSplitOptions.RemoveEmptyEntries);
            txtAddress1.Text = " ";
            foreach (string addr1 in address1)
            {
                txtAddress1.Text += addr1 + " ";
            }
            txtAddress1.Text = txtAddress1.Text.Trim();

            TextInfo ad2 = CultureInfo.CurrentCulture.TextInfo;

            txtAddress2.Text = ad2.ToTitleCase(txtAddress2.Text.ToLower());
            char[] add2 = { ' ', '!' };
            string[] address2 = txtAddress2.Text.Split(add2, StringSplitOptions.RemoveEmptyEntries);
            txtAddress2.Text = " ";
            foreach (string addr2 in address2)
            {
                txtAddress2.Text += addr2 + " ";
            }
            txtAddress2.Text = txtAddress2.Text.Trim();



            TextInfo st = CultureInfo.CurrentCulture.TextInfo;

            txtState.Text = st.ToTitleCase(txtState.Text.ToLower());
            char[] sta = { ' ', ',', '!', '.' };
            string[] state = txtState.Text.Split(sta, StringSplitOptions.RemoveEmptyEntries);
            txtState.Text = " ";
            foreach (string stat in state)
            {
                txtState.Text += stat + " ";
            }
            txtState.Text = txtState.Text.Trim();

            TextInfo co = CultureInfo.CurrentCulture.TextInfo;

            txtCountry.Text = co.ToTitleCase(txtCountry.Text.ToLower());
            char[] cou = { ' ', ',', '!', '.' };
            string[] country = txtCountry.Text.Split(cou, StringSplitOptions.RemoveEmptyEntries);
            txtCountry.Text = " ";
            foreach (string coun in country)
            {
                txtCountry.Text += coun + " ";
            }
            txtCountry.Text = txtCountry.Text.Trim();




            if (rdbFemale.Checked == false && rdbMale.Checked == false)
            {
                lblGender.Text = "Select the Gender";
            }
            else
            {
                lblGender.Text = "";
            }

            if (ddlIsFulltime.SelectedIndex == 0)
            {
                lblDuration.Text = "Select Duration";
            }
            else
            {
                lblDuration.Text = "";
            }

            if (cbBIPIC.Checked == false && cbMPC.Checked == false)
            {
                lblCourse.Text = "select Course";
            }
            else
            {
                lblCourse.Text = "";
            }

            string constr = "SERVER=LAPTOP-NN0M0FIR\\SQLEXPRESS;DATABASE=Training;USER ID=sa;Password=reddy321$";
            SqlConnection con = new SqlConnection(constr);
            SqlCommand cmd = new SqlCommand("InsertStudentApplication");
            cmd.Connection = con;
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.CommandText = "InsertStudentApplication";
            cmd.Parameters.AddWithValue("@ID", txtID.Text.Trim());
            cmd.Parameters.AddWithValue("@FirstName", txtFirstName.Text.Trim());
            cmd.Parameters.AddWithValue("@LastName", txtLastName.Text.Trim());
            cmd.Parameters.AddWithValue("@DOB", txtDOB.Text.Trim());
            cmd.Parameters.AddWithValue("@Gender", rdbMale.Checked ? "Male" : "Female");
            cmd.Parameters.AddWithValue("@Education", txtEducation.Text.Trim());
            cmd.Parameters.AddWithValue("@Address1", txtAddress1.Text.Trim());
            cmd.Parameters.AddWithValue("@Address2", txtAddress2.Text.Trim());
            cmd.Parameters.AddWithValue("@State", txtState.Text.Trim());
            cmd.Parameters.AddWithValue("@Country", txtCountry.Text.Trim());
            //  cmd.Parameters.AddWithValue("@CoursesApplied", cbMPC.Checked.ToString());
            cmd.Parameters.AddWithValue("@CoursesApplied", cbBIPIC.Checked ? "MPC" : "BIPC");

            cmd.Parameters.AddWithValue("@Duration", ddlIsFulltime.SelectedValue);
            cmd.Parameters.AddWithValue("@Fee", txtFee.Text.Trim());
            try
            {
                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
                lblmsg.Text = "Done!";
            }
            catch (Exception ex)
            {
                lblmsg.Text = "error in the page.";
                lblmsg.Text = "error " + ex.Message;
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
            string str = txtID.Text.Trim();
            if (str == null || str == "")
            {
                lblmsg.Text = "Enter valid ID";
                return;
            }

            string strcon = "SERVER=LAPTOP-NN0M0FIR\\SQLEXPRESS;DATABASE=Training;USER ID=sa;Password=reddy321$";
            SqlConnection con = new SqlConnection(strcon);
            SqlCommand cmd = new SqlCommand("GetStudentApplication");
            cmd.Connection = con;
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@ID", txtID.Text.Trim());
            try
            {
                con.Open();
                SqlDataReader rdr = cmd.ExecuteReader();
                if (rdr.HasRows)
                {
                    rdr.Read();
                    txtFirstName.Text = rdr["FirstName"].ToString();
                    txtLastName.Text = rdr["LastName"].ToString();
                    txtDOB.Text = Convert.ToDateTime(rdr["DOB"].ToString()).ToString("yyyy-MM-dd");

                    if (rdr["Gender"].ToString().ToUpper() == "MALE")
                    {
                        rdbMale.Checked = true;
                    }
                    else
                    {
                        rdbFemale.Checked = true;
                    }

                    txtEducation.Text = rdr["Education"].ToString();
                    txtAddress1.Text = rdr["Address1"].ToString();
                    txtAddress2.Text = rdr["Address2"].ToString();
                    txtState.Text = rdr["State"].ToString();
                    txtCountry.Text = rdr["Country"].ToString();
                    if (rdr["CoursesApplied"].ToString().ToUpper() == "MPC")
                    {
                        cbMPC.Checked = true;
                    }
                    else
                    {
                        cbBIPIC.Checked = true;
                    }

                    ddlIsFulltime.SelectedIndex = ddlIsFulltime.Items.IndexOf(new ListItem(rdr["Duration"].ToString()));
                    txtFee.Text = rdr["Fee"].ToString();
                    lblmsg.Text = "Success! Data Found";

                }
                else
                {
                    lblmsg.Text = "Data Not Found";
                }
            }
            catch (Exception ex)
            {
                lblmsg.Text = "Error in getting data." + ex.Message;
            }
            finally
            {
                if (con.State == ConnectionState.Open)
                {
                    con.Close();
                }
            }
        }

        protected void btnupdate_Click(object sender, EventArgs e)
        {
            string constr = "SERVER=LAPTOP-NN0M0FIR\\SQLEXPRESS;DATABASE=Training;USER ID=sa;Password=reddy321$";
            SqlConnection con = new SqlConnection(constr);
            SqlCommand cmd = new SqlCommand("UpdateStudentApplication", con);
            //cmd.Connection = con;
            cmd.CommandType = CommandType.StoredProcedure;
            //cmd.CommandText = "UpdateApplication";
            cmd.Parameters.AddWithValue("@ID", txtID.Text.Trim());
            cmd.Parameters.AddWithValue("@FirstName", txtFirstName.Text.Trim());
            cmd.Parameters.AddWithValue("@LastName", txtLastName.Text.Trim());
            cmd.Parameters.AddWithValue("@DOB", txtDOB.Text.Trim());
            cmd.Parameters.AddWithValue("@Gender", rdbMale.Checked ? "Male" : "Female");
            cmd.Parameters.AddWithValue("@Education", txtEducation.Text.Trim());
            cmd.Parameters.AddWithValue("@Address1", txtAddress1.Text.Trim());
            cmd.Parameters.AddWithValue("@Address2", txtAddress2.Text.Trim());
            cmd.Parameters.AddWithValue("@State", txtState.Text.Trim());
            cmd.Parameters.AddWithValue("@Country", txtCountry.Text.Trim());
            //  cmd.Parameters.AddWithValue("@CoursesApplied", cbMPC.Checked.ToString());
            cmd.Parameters.AddWithValue("@CoursesApplied", cbBIPIC.Checked ? "MPC" : "BIPC");

            cmd.Parameters.AddWithValue("@Duration", ddlIsFulltime.SelectedValue);
            cmd.Parameters.AddWithValue("@Fee", txtFee.Text.Trim());

            try
            {
                con.Open();
                int row = cmd.ExecuteNonQuery();
                // con.Close();
                lblmsg.Text = "UPDATED SUCESSFULLY";
                lblmsg.ForeColor = System.Drawing.Color.CadetBlue;
            }
            catch (Exception ex)
            {
                lblmsg.Text = "ErrorInPage";
                lblmsg.Text = "Error" + ex.Message;
            }
            finally
            {
                if (con.State == ConnectionState.Open)
                {
                    con.Close();
                }
            }
        }
    }
}

    