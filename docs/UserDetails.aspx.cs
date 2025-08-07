using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace Pet_Grooming_Appointment_Reservation_System
{
    public partial class UserDetails : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnAddUser_Click1(object sender, EventArgs e)
        {
            // Retrieve the user input from the textboxes
            string name = txtName.Text;
            string address = txtUserAddress.Text;
            string gender = txtUserGender.Text;
            string phone = txtUserPhone.Text;
            string email = txtUserEmail.Text;
            string username = txtUserName.Text;
            string password = txtUserPassword.Text;

            // Connection string to your database
            string connectionString = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\PetGroomingData.mdf;Integrated Security=True";

            // SQL query to insert user data into the database
            string query = "INSERT INTO [Customer] ([Name], [Address], [Gender], [Phone], [Email], [Username], [Password]) " +
                           "VALUES (@Name, @Address, @Gender, @Phone, @Email, @Username, @Password)";

            // Create SqlConnection and SqlCommand objects
            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    // Add parameters to the SqlCommand
                    command.Parameters.AddWithValue("@Name", name);
                    command.Parameters.AddWithValue("@Address", address);
                    command.Parameters.AddWithValue("@Gender", gender);
                    command.Parameters.AddWithValue("@Phone", phone);
                    command.Parameters.AddWithValue("@Email", email);
                    command.Parameters.AddWithValue("@Username", username);
                    command.Parameters.AddWithValue("@Password", password);

                    // Open the connection
                    connection.Open();

                    // Execute the command
                    command.ExecuteNonQuery();
                }
                BindUserDetails();
            }

            // After insertion, you might want to clear the textboxes
            ClearTextBoxes();

            // You can also optionally display a success message or redirect the user to another page
            // Response.Redirect("SuccessPage.aspx");
        }

        // Helper method to clear all textboxes
        private void ClearTextBoxes()
        {
            txtName.Text = "";
            txtUserAddress.Text = "";
            txtUserGender.Text = "";
            txtUserPhone.Text = "";
            txtUserEmail.Text = "";
            txtUserName.Text = "";
            txtUserPassword.Text = "";
        }

        private void BindUserDetails()
        {
            SqlDataSource1.DataBind(); // Refresh the data source
            GridView1.DataBind(); // Rebind the GridView
        }

    }
}
