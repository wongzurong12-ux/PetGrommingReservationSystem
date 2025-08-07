using System;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;

namespace Pet_Grooming_Appointment_Reservation_System
{
    public partial class Appointment : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Check if the user is logged in
            if (Session["Username"] == null)
            {
                // Redirect the user to the login page if not logged in
                Response.Redirect("~/Login.aspx");
            }
            else
            {
                // Continue loading the page if the user is logged in
                if (!IsPostBack)
                {
                    lblTime.Text = "You are accessing this page on " + DateTime.Now.ToString();
                }
            }
        }

        protected void Calendar1_SelectionChanged(object sender, EventArgs e)
        {
            txtDepartDt.Text = calDepartDt.SelectedDate.ToShortDateString();
        }

        protected void btnConfirm_Click(object sender, EventArgs e)
        {
            string name = txtName.Text;
            string phone = txtPhone.Text;
            string email = txtEmail.Text;
            string petName = txtPet.Text;
            string petType = PetRadioButtonList.SelectedValue;
            string appointmentDate = txtDepartDt.Text;
            string additionalDetails = txtDetail.Text;
            string firstTime = VisitRadioButtonList.SelectedValue;
            string selectedServices = "";

            foreach (ListItem item in ServiceBoxList.Items)
            {
                if (item.Selected)
                {
                    selectedServices += item.Text + ", ";
                }
            }

            selectedServices = selectedServices.TrimEnd(',', ' ');

            string connectionString = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\PetGroomingData.mdf;Integrated Security=True";
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = @"INSERT INTO Appointments (Name, Phone, Email, PetName, PetType, AppointmentDate, AdditionalDetails, FirstTime, SelectedServices) 
                                 VALUES (@Name, @Phone, @Email, @PetName, @PetType, @AppointmentDate, @AdditionalDetails, @FirstTime, @SelectedServices)";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Name", name);
                cmd.Parameters.AddWithValue("@Phone", phone);
                cmd.Parameters.AddWithValue("@Email", email);
                cmd.Parameters.AddWithValue("@PetName", petName);
                cmd.Parameters.AddWithValue("@PetType", petType);
                cmd.Parameters.AddWithValue("@AppointmentDate", appointmentDate);
                cmd.Parameters.AddWithValue("@AdditionalDetails", additionalDetails);
                cmd.Parameters.AddWithValue("@FirstTime", firstTime);
                cmd.Parameters.AddWithValue("@SelectedServices", selectedServices);

                con.Open();
                cmd.ExecuteNonQuery();
            }

            lblError.Text = "Appointment confirmed successfully!";
            // If you want to stay on the same page after confirmation, comment the following line
            Response.Redirect("~/Profile.aspx");
        }
    }
}
