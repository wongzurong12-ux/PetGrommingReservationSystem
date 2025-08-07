using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Pet_Grooming_Appointment_Reservation_System
{
    public partial class StaffPage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Check if the staff is logged in
                if (Session["StaffUsername"] == null)
                {
                    // Redirect to login page if not logged in
                    Response.Redirect("StaffLogin.aspx");
                }
                else
                {
                    // Get staff's name from session
                    string staffName = Session["StaffUsername"].ToString();

                    // Display welcome message with staff's name in the navigation bar
                    welcomeMessage.InnerHtml = "<a>Welcome, " + staffName + "</a>";
                }
            }
        }

        // Handle logout button click
        protected void btnLogout_Click(object sender, EventArgs e)
        {
            // Clear session variables
            Session.Clear();
            Session.Abandon();

            // Redirect to home page
            Response.Redirect("home.aspx");
        }
    }
}
