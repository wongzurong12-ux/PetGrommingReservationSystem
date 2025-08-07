<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Cart.aspx.cs" Inherits="Webassignment.Cart" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <link href="Cart.css" rel="stylesheet" />
    <center><h2>My Cart</h2></center>
    <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/Products.aspx">Continue Shopping</asp:HyperLink>
    <div class="cart-content">
        <center>
            <table class="cart-table">
                <thead>
                    <tr>
                        <th>Product</th>
                        <th>Description</th>
                        <th>Price</th>
                        <th>Quantity</th>
                        <th>Total Price</th>
                        <th></th> <!-- Empty column for remove button -->
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptCartItems" runat="server">
                        <ItemTemplate>
                            <tr>
                                <td><asp:Image ID="imgProduct" runat="server" Width="100px" Height="100px" ImageUrl='<%# Eval("ImagePath") %>' /></td>
                                <td><%# Eval("Name") %></td>
                                <td><%# Eval("Price ", "{0:}") %></td>
                                <td>
                                    <!-- Input field for quantity -->
                                    <asp:TextBox ID="txtQuantity" runat="server" Text='<%# Eval("Quantity") %>' CssClass="quantity-textbox" ReadOnly="true"></asp:TextBox>
                                    <!-- Buttons for increasing and decreasing quantity -->
                                    <asp:Button ID="btnIncrease" runat="server" Text="+" CssClass="quantity-button" CommandName="IncreaseQuantity" CommandArgument='<%# Container.ItemIndex %>' OnClick="btnIncrease_Click" />
                                    <asp:Button ID="btnDecrease" runat="server" Text="-" CssClass="quantity-button" CommandName="DecreaseQuantity" CommandArgument='<%# Container.ItemIndex %>' OnClick="btnDecrease_Click" />
                                </td>
                              <td><%# Eval("TotalPrice ", "{0:}") %></td>

                                <td><asp:Button ID="btnRemove" runat="server" Text="Remove" CssClass="remove-button" CommandName="RemoveItem" CommandArgument='<%# Container.ItemIndex %>' OnClick="btnRemove_Click" /></td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                 <tr>
    <td colspan="4" style="text-align:right">Subtotal:</td>
    <td colspan="2"><asp:Label ID="lblSubtotal" runat="server" Text="0.00" CssClass="subtotal-price"></asp:Label></td>
</tr>
<tr>
    <td colspan="4" style="text-align:right">Service Tax (6%):</td>
    <td colspan="2"><asp:Label ID="lblServiceTax" runat="server" Text="0.00" CssClass="subtotal-price"></asp:Label></td>
</tr>
<tr>
    <td colspan="4" style="text-align:right">Total:</td>
    <td colspan="2"><asp:Label ID="lblTotalAmount" runat="server" Text="0.00" CssClass="subtotal-price"></asp:Label></td>
</tr>
  <tr>
                        <td colspan="6" style="text-align:right">
<asp:Button ID="btnPlaceOrder" runat="server" Text="Place Order" CssClass="place-order-button" OnClick="btnPlaceOrder_Click" />
                        </td>
                    </tr>

                </tbody>
            </table>
        </center>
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
</asp:Content>
