using System;
using System.Collections.Generic;
using System.Globalization;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI.WebControls;
using static Webassignment.Cart;

namespace Webassignment
{
    public partial class PlaceOrder : System.Web.UI.Page
    {
        // Define your connection string
        string connectionString = "Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\\PetGroomingData.mdf;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Retrieve cart items from session
                if (Session["CartItems"] != null)
                {
                    List<ProductItem> cartItems = (List<ProductItem>)Session["CartItems"];
                    rptCartItems.DataSource = cartItems;
                    rptCartItems.DataBind();
                }

                // Retrieve subtotal, tax, and total from session
                if (Session["Subtotal"] != null)
                {
                    decimal subtotal = (decimal)Session["Subtotal"];
                    lblSubtotal.Text = subtotal.ToString("C", new CultureInfo("ms-MY")); // "ms-MY" is the culture code for Malay (Malaysia)
                }
                if (Session["Tax"] != null)
                {
                    decimal tax = (decimal)Session["Tax"];
                    lblTax.Text = tax.ToString("C", new CultureInfo("ms-MY"));
                }
                if (Session["Total"] != null)
                {
                    decimal total = (decimal)Session["Total"];
                    lblTotalAmount.Text = total.ToString("C", new CultureInfo("ms-MY"));
                }

            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            // Initialize variables to store form data
            string username = txtName.Text;
            string address = txtAddress.Text;
            string phoneNumber = txtPhoneNumber.Text;

            // Establish a connection to the database
            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                // Open the connection
                connection.Open();

                // Loop through each repeater item to insert order details
                foreach (RepeaterItem item in rptCartItems.Items)
                {
                    // Find controls within the repeater item
                    Label lblProductName = (Label)item.FindControl("lblProductName");
                    Label lblQuantity = (Label)item.FindControl("lblQuantity");

                    // Retrieve product details from the controls
                    if (lblProductName != null && lblQuantity != null)
                    {
                        string productName = lblProductName.Text;
                        int productQuantity = int.Parse(lblQuantity.Text);

                        // Define your SQL query to insert data into the Orders table
                        string query = "INSERT INTO Orderss(ProductName, Username, Address, PhoneNumber, Quantity) " +
                                       "VALUES (@ProductName, @Username, @Address, @PhoneNumber, @Quantity)";

                        // Create a SqlCommand object
                        using (SqlCommand command = new SqlCommand(query, connection))
                        {
                            // Add parameters to the command
                            command.Parameters.AddWithValue("@ProductName", productName);
                            command.Parameters.AddWithValue("@Username", username);
                            command.Parameters.AddWithValue("@Address", address);
                            command.Parameters.AddWithValue("@PhoneNumber", phoneNumber);
                            command.Parameters.AddWithValue("@Quantity", productQuantity);

                            // Execute the command
                            int rowsAffected = command.ExecuteNonQuery();

                            // Check if the data was successfully inserted
                            if (rowsAffected <= 0)
                            {
                                // Display an error message if insertion fails
                                ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Failed to place the order for product: " + productName + ". Please try again later.');", true);
                                return; // Exit the method
                            }
                        }
                    }
                }

                // Close the connection
                connection.Close();
            }

            // Display a success message using JavaScript alert
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Your order has been placed successfully!'); window.location.href = 'Home.aspx';", true);
        }


    }
}
