using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.EnterpriseServices;
using System.Web.UI.WebControls;

namespace Webassignment
{
    public partial class Cart : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {

                // Check if the user is logged in
                if (Session["Username"] != null)
                {
                    string username = Session["Username"].ToString();
                    // User is logged in, proceed to load cart items
                    BindCartItems();
                    CalculateSubtotal();

                }
                else
                {
                    // Redirect the user to the login page if not logged in
                    Response.Redirect("~/Login.aspx");
                }
               
               
            }
        }

        private void BindCartItems()
        {
            List<ProductItem> cartItems = Session["CartItems"] as List<ProductItem>;
            if (cartItems != null && cartItems.Count > 0)
            {
                rptCartItems.DataSource = cartItems;
                rptCartItems.DataBind();
            }
            else
            {
                // No items in the cart, you can display a message or hide the cart content
            }
        }

        protected void btnPlaceOrder_Click(object sender, EventArgs e)
        {
            // Gather necessary information
            List<ProductItem> cartItems = Session["CartItems"] as List<ProductItem>;
            decimal subtotal = CalculateSubtotal();
            decimal tax = subtotal * 0.06m; // 6% tax
            decimal total = subtotal + tax;

            // Store data in session variables
            Session["CartItems"] = cartItems;
            Session["Subtotal"] = subtotal;
            Session["Tax"] = tax;
            Session["Total"] = total;

            // Redirect to the PlaceOrder page
            Response.Redirect("~/PlaceOrder.aspx");
        }


        private decimal CalculateSubtotal()
        {
            decimal subtotal = 0;
            List<ProductItem> cartItems = Session["CartItems"] as List<ProductItem>;
            if (cartItems != null && cartItems.Count > 0)
            {
                foreach (ProductItem item in cartItems)
                {
                    subtotal += item.Price * item.Quantity;
                }

                // Calculate service tax (6% of subtotal)
                decimal serviceTax = subtotal * 0.06m;

                // Calculate total amount
                decimal totalAmount = subtotal + serviceTax;

                // Display subtotal, service tax, and total amount
                lblSubtotal.Text = string.Format("RM {0:0.00}", subtotal);
                lblServiceTax.Text = string.Format("RM {0:0.00}", serviceTax);
                lblTotalAmount.Text = string.Format("RM {0:0.00}", totalAmount);
            }
            else
            {
                lblSubtotal.Text = "RM 0.00";
                lblServiceTax.Text = "RM 0.00";
                lblTotalAmount.Text = "RM 0.00";
            }

            return subtotal;
        }


        protected void btnIncrease_Click(object sender, EventArgs e)
        {
            Button btnIncrease = (Button)sender;
            int index = Convert.ToInt32(btnIncrease.CommandArgument);
            List<ProductItem> cartItems = Session["CartItems"] as List<ProductItem>;
            cartItems[index].Quantity++;
            Session["CartItems"] = cartItems;
            BindCartItems();
            CalculateSubtotal();
        }

        protected void btnDecrease_Click(object sender, EventArgs e)
        {
            Button btnDecrease = (Button)sender;
            int index = Convert.ToInt32(btnDecrease.CommandArgument);
            List<ProductItem> cartItems = Session["CartItems"] as List<ProductItem>;
            if (cartItems[index].Quantity > 0)
            {
                cartItems[index].Quantity--;
                Session["CartItems"] = cartItems;
                BindCartItems();
                CalculateSubtotal();
            }
        }

        protected void btnRemove_Click(object sender, EventArgs e)
        {
            Button btnRemove = (Button)sender;
            int index = Convert.ToInt32(btnRemove.CommandArgument);
            List<ProductItem> cartItems = Session["CartItems"] as List<ProductItem>;
            cartItems.RemoveAt(index);
            Session["CartItems"] = cartItems;
            BindCartItems();
            CalculateSubtotal();
        }

        

        public class ProductItem
        {
            public string Name { get; set; }
            public decimal Price { get; set; }
            public string ImagePath { get; set; }
            public int Quantity { get; set; }

            public decimal TotalPrice
            {
                get { return Price * Quantity; }
            }
        }
    }
}
