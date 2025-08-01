using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Net.Mail;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Employee_Management_System
{
    public partial class usersignup : System.Web.UI.Page
    {
        string conn = ConfigurationManager.ConnectionStrings["con"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            if (CheckEmployee())
            {
                Response.Write("<script>alert('Employee ID Already owned');</script>");
            }
            else
            {
                signUpEmployee();
                clearForm();
            }

            
            
        }

        bool CheckEmployee()
        {

            try
            {
                SqlConnection con = new SqlConnection(conn);
                if (con.State == ConnectionState.Closed)
                {
                    con.Open();
                }

                SqlCommand cmd = new SqlCommand("SELECT * from employee_master_tbl where employee_id='"+TextBox6.Text.Trim()+"'", con);

                SqlDataAdapter dapt = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                dapt.Fill(dt);

                if(dt.Rows.Count >= 1)
                {
                    return true;
                }
                else
                {
                    return false;
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('" + ex.Message + "');</script>");
                return false;
            }
        }

        void signUpEmployee()
        {
            string full_name = TextBox1.Text.Trim();
            string email = TextBox4.Text.Trim();

            try
            {
                SqlConnection con = new SqlConnection(conn);
                if (con.State == ConnectionState.Closed)
                {
                    con.Open();
                }

                SqlCommand cmd = new SqlCommand("INSERT INTO employee_master_tbl (full_name,date_of_hire,contact_number,email,department,gender,work_office,home_address,employee_id,password,contract_status) values(@full_name,@date_of_hire,@contact_number,@email,@department,@gender,@work_office,@home_address,@employee_id,@password,@contract_status)", con);
                cmd.Parameters.AddWithValue("@full_name", TextBox1.Text.Trim());
                cmd.Parameters.AddWithValue("@date_of_hire", TextBox2.Text);
                cmd.Parameters.AddWithValue("@contact_number", TextBox3.Text.Trim());
                cmd.Parameters.AddWithValue("@email", TextBox4.Text.Trim());
                cmd.Parameters.AddWithValue("department", DropdownList1.SelectedItem.ToString());
                cmd.Parameters.AddWithValue("@gender", DropdownList2.SelectedItem.Value.ToString());
                cmd.Parameters.AddWithValue("@work_office", DropdownList3.SelectedItem.ToString());
                cmd.Parameters.AddWithValue("@home_address", TextBox5.Text.Trim());
                cmd.Parameters.AddWithValue("@employee_id", TextBox6.Text.Trim());
                cmd.Parameters.AddWithValue("@password", TextBox7.Text.Trim());
                cmd.Parameters.AddWithValue("@contract_status", "Active");

                cmd.ExecuteNonQuery();

                con.Close();
                Response.Write("<script>alert('SignUp Successful, Go to User Login to login!');</script>");

            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('" + ex.Message + "');</script>");
            }
        }

        void clearForm()
        {
            TextBox1.Text = "";
            TextBox2.Text = "";
            TextBox3.Text = "";
            TextBox4.Text = "";
            DropdownList1.SelectedIndex = 0;
            DropdownList2.SelectedIndex = 0;
            DropdownList3.SelectedIndex = 0;
            TextBox5.Text = "";
            TextBox6.Text = "";
            TextBox7.Text = "";

        }
    }
}