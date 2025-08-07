using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.Web.UI.WebControls;
using ProductDDL;
using static Webassignment.Cart; // Assuming Cart class is in the same namespace or available

namespace Webassignment
{
    public partial class Shop : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindProducts();
            }
        }

        private void BindProducts()
        {
            DAL dal = new DAL();
            List<Product> products = dal.GetProductsFromDatabase();

            if (products != null && products.Count > 0)
            {
                Repeater1.DataSource = products;
                Repeater1.DataBind();
            }
        }

        protected void Repeater1_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "AddToCart")
            {
                // Check if the user is logged in
                if (Session["Username"] == null)
                {
                    // If not logged in, redirect to login page
                    Response.Redirect("~/Login.aspx?redirectUrl=AddToCart");
                }
                else
                {
                    // If logged in, proceed to add the product to the cart
                    string productName = e.CommandArgument.ToString();

                    // Check if the cart session variable exists
                    List<ProductItem> cartItems;
                    if (Session["CartItems"] == null)
                    {
                        // If the cart session variable doesn't exist, create a new list
                        cartItems = new List<ProductItem>();
                    }
                    else
                    {
                        // If the cart session variable exists, retrieve the list
                        cartItems = (List<ProductItem>)Session["CartItems"];
                    }

                    // Check if the product already exists in the cart
                    ProductItem existingItem = cartItems.Find(item => item.Name == productName);
                    if (existingItem != null)
                    {
                        // If the product exists, increase its quantity
                        existingItem.Quantity++;
                    }
                    else
                    {
                        // If the product doesn't exist, create a new item and add it to the cart
                        ProductItem productItem = new ProductItem
                        {
                            Name = productName,
                            Price = GetProductPrice(productName),
                            ImagePath = GetProductImagePath(productName),
                            Quantity = 1
                        };
                        cartItems.Add(productItem);
                    }

                    // Update the cart session variable
                    Session["CartItems"] = cartItems;

                    // Show a message to the user
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Item added to cart successfully.');", true);
                }
            }
        }


        private string GetProductImagePath(string productName)
        {
            string imagePath = string.Empty;

            // Assuming you have an instance of the DAL class
            DAL dal = new DAL();

            // Call the method from DAL to get the product image path
            imagePath = dal.GetProductImagePath(productName);

            return imagePath;
        }

        private decimal GetProductPrice(string productName)
        {
            decimal productPrice = 0;

            // Assuming you have an instance of the DAL class
            DAL dal = new DAL();

            // Call the method from DAL to get the product price
            productPrice = dal.GetProductPrice(productName);

            return productPrice;
        }

    }
}
