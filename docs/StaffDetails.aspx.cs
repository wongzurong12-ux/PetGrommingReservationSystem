using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace Pet_Grooming_Appointment_Reservation_System
{
    public partial class StaffDetails : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnAddStaff_Click(object sender, EventArgs e)
        {
            // Retrieve values entered by the user
            string name = txtStaffName.Text;
            string role = txtStaffRole.Text;
            string email = txtStaffEmail.Text;
            string phone = txtStaffPhone.Text;
            string password = txtStaffPassword.Text;

            // Insert the staff member into the database
            string connectionString = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\PetGroomingData.mdf;Integrated Security=True";

            string insertQuery = "INSERT INTO [Staff] ([Name], [Role], [Email], [Phone], [Password]) VALUES (@Name, @Role, @Email, @Phone, @Password)";

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                using (SqlCommand command = new SqlCommand(insertQuery, connection))
                {
                    command.Parameters.AddWithValue("@Name", name);
                    command.Parameters.AddWithValue("@Role", role);
                    command.Parameters.AddWithValue("@Email", email);
                    command.Parameters.AddWithValue("@Phone", phone);
                    command.Parameters.AddWithValue("@Password", password);

                    connection.Open();
                    command.ExecuteNonQuery();
                }
            }

            // Refresh the grid view to reflect the changes
            GridView1.DataBind();

            // Optionally, you can clear the text boxes after adding a staff member
            ClearTextBoxes();
        }

        private void ClearTextBoxes()
        {
            txtStaffName.Text = "";
            txtStaffRole.Text = "";
            txtStaffEmail.Text = "";
            txtStaffPhone.Text = "";
            txtStaffPassword.Text = "";
        }

    }
}
