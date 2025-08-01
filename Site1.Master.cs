using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Employee_Management_System
{
    public partial class Site1 : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                if (Session["role"].Equals(""))
                {
                    LinkButton1.Visible = true;//Employee login
                    LinkButton2.Visible = true;//signUp
                    LinkButton3.Visible = false;//loguot
                    LinkButton7.Visible = false;//Hello welcome
                    LinkButton4.Visible = true;//privay policy

                    LinkButton5.Visible = false;    //Employee Management
                    LinkButton11.Visible = false;   //Apply/Track Leave
                    LinkButton10.Visible = false;  //Profile update
                    LinkButton9.Visible = false;  //Reviews n reports
                    LinkButton8.Visible = false;  //Leave management
                    LinkButton6.Visible = true;   //admin login
                }
                else if (Session["role"].Equals("employee"))
                {
                    LinkButton1.Visible = false;//Employee login
                    LinkButton2.Visible = false;//signUp
                    LinkButton3.Visible = true;//loguot
                    LinkButton7.Visible = true;//Hello welcome
                    LinkButton7.Text ="Hello "+ Session["fullname"].ToString();

                    LinkButton4.Visible = false;//privay policy

                    LinkButton5.Visible = false;    //Employee Management
                    LinkButton11.Visible = true;   //Apply/Track Leave
                    LinkButton10.Visible = true;  //Profile update
                    LinkButton9.Visible = false;  //Reviews n reports
                    LinkButton8.Visible = false;  //Leave management
                    LinkButton6.Visible = true;   //admin login
                }
                else if (Session["role"].Equals("admin"))
                {
                    LinkButton1.Visible = false;//Employee login
                    LinkButton2.Visible = false;//signUp
                    LinkButton3.Visible = true;//loguot
                    LinkButton7.Visible = true;//Hello welcome
                    LinkButton7.Text = "Hello Manager";

                    LinkButton4.Visible = false;//privay policy

                    LinkButton5.Visible = true;    //Employee Management
                    LinkButton11.Visible = false;   //Apply/Track Leave
                    LinkButton10.Visible = false;  //Profile update
                    LinkButton9.Visible = true;  //Reviews n reports
                    LinkButton8.Visible = true;  //Leave management
                    LinkButton6.Visible = false;   //admin login


                }

            }
            catch(Exception ex)
            {
               // Response.Write("<script>alert('Error Says: " + ex.Message + "');</script>");
            }
        }

        protected void LinkButton6_Click(object sender, EventArgs e)
        {
            Response.Redirect("adminlogin.aspx");

        }

        protected void LinkButton5_Click(object sender, EventArgs e)
        {
            Response.Redirect("adminemployeemanagement.aspx");
        }

        protected void LinkButton8_Click(object sender, EventArgs e)
        {
            Response.Redirect("adminleavemanagement.aspx");
        }

        protected void LinkButton9_Click(object sender, EventArgs e)
        {

        }

        protected void LinkButton10_Click(object sender, EventArgs e)
        {
            Response.Redirect("userprofile.aspx");
        }

        protected void LinkButton11_Click(object sender, EventArgs e)
        {
            Response.Redirect("leaveapplication.aspx");
        }

        protected void LinkButton2_Click(object sender, EventArgs e)
        {
            Response.Redirect("usersignup.aspx");
        }

        protected void LinkButton1_Click(object sender, EventArgs e)
        {
            Response.Redirect("userlogin.aspx");
        }

        protected void LinkButton3_Click(object sender, EventArgs e)
        {
            Session["username"] = "";
            Session["fullname"] = "";
            Session["role"] = "";
            Session["status"] = "";

            LinkButton1.Visible = true;//Employee login
            LinkButton2.Visible = true;//signUp
            LinkButton3.Visible = false;//loguot
            LinkButton7.Visible = false;//Hello welcome
            LinkButton4.Visible = true;//privay policy

            LinkButton5.Visible = false;    //Employee Management
            LinkButton11.Visible = false;   //Apply/Track Leave
            LinkButton10.Visible = false;  //Profile update
            LinkButton9.Visible = false;  //Reviews n reports
            LinkButton8.Visible = false;  //Leave management
            LinkButton6.Visible = true;   //admin login
            Response.Redirect("homepage.aspx");
        }
    }
}