<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="PlaceOrder.aspx.cs" Inherits="Webassignment.PlaceOrder" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <link href="PlaceOrder.css" rel="stylesheet" />
      <style>
    .error {
        color: red;
    }
</style>
    <h2>Place Order</h2>
    <div>
        <h3>Cart Items</h3>
        <table class="cart-table">
            <thead>
                <tr>
                    <th>Image</th>
                    <th>Product Name</th>
                    <th>Price</th>
                    <th>Quantity</th>
                    <th>Total</th>
                </tr>
            </thead>
            <tbody>
                <asp:Repeater ID="rptCartItems" runat="server">
                    <ItemTemplate>
                        <tr>
                            <td><asp:Image ID="imgProduct" runat="server" CssClass="product-image" ImageUrl='<%# Eval("ImagePath") %>' /></td>
                            <td><asp:Label ID="lblProductName" runat="server" CssClass="product-label" Text='<%# Eval("Name") %>'></asp:Label></td>
                            <td><asp:Label ID="lblProductPrice" runat="server" CssClass="product-label" Text='<%# string.Format("{0:}", Eval("Price")) %>'></asp:Label></td>
                            <td><asp:Label ID="lblQuantity" runat="server" CssClass="product-label" Text='<%# Eval("Quantity") %>'></asp:Label></td>
                            <td><asp:Label ID="lblTotal" runat="server" CssClass="product-label" Text='<%# string.Format("{0:}", (decimal)Eval("Price") * (int)Eval("Quantity")) %>'></asp:Label></td>
                        </tr>
                    </ItemTemplate>
                </asp:Repeater>
                <tr>
                    <td colspan="4" style="text-align: right">Subtotal:</td>
                    <td><asp:Label ID="lblSubtotal" runat="server" CssClass="subtotal-label"></asp:Label></td>
                </tr>
                <tr>
                    <td colspan="4" style="text-align: right">Tax (6%):</td>
                    <td><asp:Label ID="lblTax" runat="server" CssClass="subtotal-label"></asp:Label></td>
                </tr>
                <tr>
                    <td colspan="4" style="text-align: right">Total:</td>
                    <td><asp:Label ID="lblTotalAmount" runat="server" CssClass="subtotal-label"></asp:Label></td>
                </tr>
                <tr>
                    <td colspan="5">
                        <div class="delivery-payment-container">
                            <div class="delivery-form">
                                <h3>Delivery Details</h3>
                                <table>
                                    <tr>
                                        <td><asp:Label ID="lblName" runat="server" Text="Name:" CssClass="delivery-label"></asp:Label></td>
                                        <td><asp:TextBox ID="txtName" runat="server" CssClass="delivery-textbox"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtName" CssClass="error" Display="Dynamic" ErrorMessage="Name is required">*</asp:RequiredFieldValidator>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td><asp:Label ID="lblAddress" runat="server" Text="Address:" CssClass="delivery-label"></asp:Label></td>
                                        <td><asp:TextBox ID="txtAddress" runat="server" TextMode="MultiLine" CssClass="delivery-textbox"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtAddress" CssClass="error" Display="Dynamic" ErrorMessage="Address Required">*</asp:RequiredFieldValidator>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td><asp:Label ID="lblPhoneNumber" runat="server" Text="Phone Number:" CssClass="delivery-label"></asp:Label></td>
                                        <td><asp:TextBox ID="txtPhoneNumber" runat="server" CssClass="delivery-textbox"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtPhoneNumber" Display="Dynamic" ErrorMessage="Phone number is required" CssClass="error">*</asp:RequiredFieldValidator>
                                        </td>
                                    </tr>
                                </table>
                            </div>
                           <div class="payment-form">
    <h3>Payment Details</h3>
    <table class="auto-style1">
        <tr>
            <td><asp:Label ID="lblCardNumber" runat="server" AssociatedControlID="txtCardNumber" Text="Card Number:"></asp:Label></td>
            <td><asp:TextBox ID="txtCardNumber" runat="server" CssClass="form-control" placeholder="Enter your card number"></asp:TextBox><asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="txtCardNumber" Display="Dynamic" ErrorMessage="Card number is required" CssClass="error">*</asp:RequiredFieldValidator></td>
        </tr>
        <tr>
            <td><asp:Label ID="lblCardHolder" runat="server" AssociatedControlID="txtCardHolder" Text="Cardholder Name:"></asp:Label></td>
            <td><asp:TextBox ID="txtCardHolder" runat="server" CssClass="form-control" placeholder="Enter the cardholder name"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="txtCardHolder" CssClass="error" Display="Dynamic" ErrorMessage="Cardholder name  is required">*</asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td><asp:Label ID="lblExpiryDate" runat="server" AssociatedControlID="txtExpiryDate" Text="Expiry Date:"></asp:Label></td>
            <td><asp:TextBox ID="txtExpiryDate" runat="server" CssClass="form-control" placeholder="MM/YY"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="txtExpiryDate" CssClass="error" Display="Dynamic" ErrorMessage="Expiry Date is required">*</asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td><asp:Label ID="lblCVV" runat="server" AssociatedControlID="txtCVV" Text="CVV:"></asp:Label></td>
            <td><asp:TextBox ID="txtCVV" runat="server" CssClass="form-control" placeholder="Enter the CVV"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ControlToValidate="txtCVV" CssClass="error" Display="Dynamic" ErrorMessage="CVV is required">*</asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td><asp:Label ID="lblBillingAddress" runat="server" AssociatedControlID="txtBillingAddress" Text="Billing Address:"></asp:Label></td>
            <td><asp:TextBox ID="txtBillingAddress" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="Enter your billing address"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" ControlToValidate="txtBillingAddress" CssClass="error" Display="Dynamic" ErrorMessage="Billing Address required">*</asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td><asp:Label ID="lblPostalCode" runat="server" AssociatedControlID="txtPostalCode" Text="Postal Code:"></asp:Label></td>
            <td><asp:TextBox ID="txtPostalCode" runat="server" CssClass="form-control" placeholder="Enter your postal code"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server" ControlToValidate="txtPostalCode" CssClass="error" Display="Dynamic" ErrorMessage="Post Code is required">*</asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td>
                <asp:Literal ID="Literal1" runat="server"></asp:Literal>
                <asp:ValidationSummary ID="ValidationSummary1" runat="server" CssClass="error" />
            </td>
        </tr>
        <tr>
            <center><td><asp:Button ID="btnSubmit" runat="server" Text="Place Order" CssClass="submit-button" OnClick="btnSubmit_Click"  /></td></center>
        </tr>
    </table>

                                   <!--Start of Tawk.to Script-->
<script type="text/javascript">
var Tawk_API=Tawk_API||{}, Tawk_LoadStart=new Date();
(function(){
var s1=document.createElement("script"),s0=document.getElementsByTagName("script")[0];
s1.async=true;
s1.src='https://embed.tawk.to/660dbbea1ec1082f04de9c7d/1hqiqc3oi';
s1.charset='UTF-8';
s1.setAttribute('crossorigin','*');
s0.parentNode.insertBefore(s1,s0);
})();
</script>
<!--End of Tawk.to Script-->
</div>

                        <!-- Submit Button -->
       <center></center> 
                    </td>
                </tr>
            </tbody>
        </table>
    </div>
</asp:Content>
<asp:Content ID="Content2" runat="server" contentplaceholderid="head">
    <style type="text/css">
        .auto-style1 {
            height: 399px;
        }
    </style>
</asp:Content>

