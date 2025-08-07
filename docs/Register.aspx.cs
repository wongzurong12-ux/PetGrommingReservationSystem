using System;
using System.Data.SqlClient;
using System.Web.UI;
using System.Net.Mail;

namespace Webassignment
{
    public partial class Register : System.Web.UI.Page
    {
        protected void RegisterButton_Click(object sender, EventArgs e)
        {
            string name = NameTextBox.Text;
            string address = AddressTextBox.Text;
            string gender = GenderRadioButtonList.SelectedValue;
            string phone = PhoneTextBox.Text;
            string email = EmailTextBox.Text;
            string username = UsernameTextBox.Text;
            string password = PasswordTextBox.Text;
            string confirmPassword = ConfirmPasswordTextBox.Text;

            // Server-side email validation
            if (!IsValidEmail(email))
            {
                string script = "alert('Please enter a valid email address.');";
                ScriptManager.RegisterStartupScript(this, GetType(), "ServerControlScript", script, true);
                return;
            }

            // Server-side password length validation
            if (!IsPasswordValid(password))
            {
                string script = "alert('Password must be at least 8 characters long.');";
                ScriptManager.RegisterStartupScript(this, GetType(), "PasswordLengthScript", script, true);
                return;
            }

            // Your existing database connection string
            string connectionString = "Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\\PetGroomingData.mdf;Integrated Security=True";

            // Your existing SQL query to insert data into the Customer table
            string query = "INSERT INTO Customer (Name, Address, Gender, Phone, Email, Username, Password) " +
                           "VALUES (@Name, @Address, @Gender, @Phone, @Email, @Username, @Password)";

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    command.Parameters.AddWithValue("@Name", name);
                    command.Parameters.AddWithValue("@Address", address);
                    command.Parameters.AddWithValue("@Gender", gender);
                    command.Parameters.AddWithValue("@Phone", phone);
                    command.Parameters.AddWithValue("@Email", email);
                    command.Parameters.AddWithValue("@Username", username);
                    command.Parameters.AddWithValue("@Password", password);

                    connection.Open();
                    int rowsAffected = command.ExecuteNonQuery();

                    if (rowsAffected > 0)
                    {
                        // Registration successful
                        string successScript = "alert('Registration successful!');";
                        ScriptManager.RegisterStartupScript(this, GetType(), "SuccessScript", successScript, true);
                        Response.Redirect("Login.aspx");
                    }
                    else
                    {
                        // Registration failed
                        string failScript = "alert('Registration failed, please try again.');";
                        ScriptManager.RegisterStartupScript(this, GetType(), "FailScript", failScript, true);
                    }
                }
            }
        }

        // Server-side email validation method
        private bool IsValidEmail(string email)
        {
            try
            {
                var addr = new MailAddress(email);
                return addr.Address == email;
            }
            catch
            {
                return false;
            }
        }

        // Server-side password length validation method
        private bool IsPasswordValid(string password)
        {
            return password.Length >= 8;
        }
    }
}
