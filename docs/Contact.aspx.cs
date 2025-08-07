using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace Webassignment
{
    public partial class Contact : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            // Retrieve user input
            string name = txtName.Text;
            string email = txtEmail.Text;
            string message = txtMessage.Text;

            // Insert into database
            string connectionString = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\PetGroomingData.mdf;Integrated Security=True";
            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                string query = "INSERT INTO ContactUs(Name, Email, Message) VALUES (@Name, @Email, @Message)";
                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    command.Parameters.AddWithValue("@Name", name);
                    command.Parameters.AddWithValue("@Email", email);
                    command.Parameters.AddWithValue("@Message", message);
                    connection.Open();
                    command.ExecuteNonQuery();
                }
            }

            // Show success message
            ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Your message has been submitted successfully.');", true);

            // Optional: Clear form fields after submission
            txtName.Text = "";
            txtEmail.Text = "";
            txtMessage.Text = "";
        }
    }
}
