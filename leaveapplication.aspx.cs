using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Employee_Management_System
{
    public partial class adminemployeemanagement : System.Web.UI.Page
    {
        string conn = ConfigurationManager.ConnectionStrings["con"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button3_Click(object sender, EventArgs e)
        {
            //Apply button
            if (CheckEmployee())
            {
                Response.Write("<script>alert('You have already applied for leave once!');</script>");
                clearForm();
            }
            else
            {
                addLeaveApplication();
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            //Go button
            if (CheckEmployee())
            {

                getEmployee();


            }
            else
            {
                Response.Write("<script>alert('Invalid ID');</script>");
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

                SqlCommand cmd = new SqlCommand("SELECT * from leave_tbl where employee_id='" + TextBox1.Text.Trim() + "'", con);

                SqlDataAdapter dapt = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                dapt.Fill(dt);

                if (dt.Rows.Count >= 1)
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

        void addLeaveApplication()
        {
            try
            {
                SqlConnection con = new SqlConnection(conn);
                if (con.State == ConnectionState.Closed)
                {
                    con.Open();

                    SqlCommand cmd = new SqlCommand("INSERT INTO leave_tbl (employee_id,full_name,department,leave_type,start_date,end_date,leave_status) values(@employee_id,@full_name,@department,@leave_type,@start_date,@end_date,@leave_status)", con);
                    cmd.Parameters.AddWithValue("@employee_id", TextBox1.Text.Trim());
                    cmd.Parameters.AddWithValue("@full_name", TextBox2.Text);
                    cmd.Parameters.AddWithValue("@department", TextBox3.Text.Trim());
                    cmd.Parameters.AddWithValue("@leave_type", TextBox4.Text.Trim());
                    cmd.Parameters.AddWithValue("@start_date", TextBox5.Text.Trim());
                    cmd.Parameters.AddWithValue("@end_date", TextBox6.Text.Trim());
                    cmd.Parameters.AddWithValue("@leave_status", "Pending");

                    cmd.ExecuteNonQuery();

                    con.Close();
                    Response.Write("<script>alert('Leave Application Success!');</script>");
                    GridView1.DataBind();
                    clearForm();
                    
                }
            }
            catch(Exception ex)
            {
                Response.Write("<script>alert('"+ex.Message+"');</script>");
            }
        }

        void deleteEmployee()
        {
            try
            {
                SqlConnection con = new SqlConnection(conn);
                if (con.State == ConnectionState.Closed)
                {
                    con.Open();

                    SqlCommand cmd = new SqlCommand("DELETE from employee_master_tbl where employee_id='" + TextBox1.Text.Trim() + "'", con);

                    cmd.ExecuteNonQuery();

                    con.Close();
                    GridView1.DataBind();

                }
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('" + ex.Message + "');</script>");
            }
        }

        void getEmployee()
        {
            try
            {
                SqlConnection con = new SqlConnection(conn);
                if (con.State == ConnectionState.Closed)
                {
                    con.Open();
                }

                SqlCommand cmd = new SqlCommand("SELECT * from employee_master_tbl where employee_id='" + TextBox1.Text.Trim() + "'", con);

                SqlDataAdapter dapt = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                dapt.Fill(dt);

                if (dt.Rows.Count >= 1)
                {
                    TextBox2.Text = dt.Rows[0][0].ToString();
                    TextBox3.Text = dt.Rows[0][4].ToString();

                }
                else
                {
                    Response.Write("<script>alert('Invalid ID');</script>");
                }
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
            TextBox5.Text = "";
            TextBox6.Text = "";

        }


    }
}