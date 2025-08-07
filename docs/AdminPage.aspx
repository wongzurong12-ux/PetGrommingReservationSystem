<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminPage.aspx.cs" Inherits="Pet_Grooming_Appointment_Reservation_System.AdminPage" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admin Page</title>
    <link rel="stylesheet" href="https://maxst.icons8.com/vue-static/landings/line-awesome/line-awesome/1.3.0/css/line-awesome.min.css" />
   
    <link href="adminpage.css" rel="stylesheet" />
</head>
<body>
    <header>
        <div class="logo">
            <asp:Image ID="Image2" runat="server" ImageUrl="~/Image/logo.png" Width="10%" /><p style="color: aqua;">Pet Pamper Pro</p>
        </div>
        <nav>
            <ul>
                <li><a href="ProductDetails.aspx">Product Details</a></li>
                <li><a href="UserDetails.aspx">User Details</a></li>
                <li><a href="StaffDetails.aspx">Staff Details</a></li>
                <li><a href="ServiceDetails.aspx">Service Details</a></li>
                <li id="welcomeMessage" runat="server"></li> <!-- Placeholder for welcome message -->
                <li><a href="AdminLogin.aspx">Log Out</a></li>
            </ul>
        </nav>
    </header>
    <form id="form1" runat="server">
        <main>
            <div class="cards">
                <!-- Cards content -->
            </div>
        </main>
        <h4>Purchase History</h4>
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT * FROM [Orderss]" DeleteCommand="DELETE FROM [Orderss] WHERE [OrderID] = @original_OrderID AND (([ProductName] = @original_ProductName) OR ([ProductName] IS NULL AND @original_ProductName IS NULL)) AND (([Username] = @original_Username) OR ([Username] IS NULL AND @original_Username IS NULL)) AND (([Address] = @original_Address) OR ([Address] IS NULL AND @original_Address IS NULL)) AND (([PhoneNumber] = @original_PhoneNumber) OR ([PhoneNumber] IS NULL AND @original_PhoneNumber IS NULL)) AND (([Quantity ] = @original_Quantity_) OR ([Quantity ] IS NULL AND @original_Quantity_ IS NULL)) AND (([OrderDate] = @original_OrderDate) OR ([OrderDate] IS NULL AND @original_OrderDate IS NULL))" InsertCommand="INSERT INTO [Orderss] ([ProductName], [Username], [Address], [PhoneNumber], [Quantity ], [OrderDate]) VALUES (@ProductName, @Username, @Address, @PhoneNumber, @Quantity_, @OrderDate)" UpdateCommand="UPDATE [Orderss] SET [ProductName] = @ProductName, [Username] = @Username, [Address] = @Address, [PhoneNumber] = @PhoneNumber, [Quantity ] = @Quantity_, [OrderDate] = @OrderDate WHERE [OrderID] = @original_OrderID AND (([ProductName] = @original_ProductName) OR ([ProductName] IS NULL AND @original_ProductName IS NULL)) AND (([Username] = @original_Username) OR ([Username] IS NULL AND @original_Username IS NULL)) AND (([Address] = @original_Address) OR ([Address] IS NULL AND @original_Address IS NULL)) AND (([PhoneNumber] = @original_PhoneNumber) OR ([PhoneNumber] IS NULL AND @original_PhoneNumber IS NULL)) AND (([Quantity ] = @original_Quantity_) OR ([Quantity ] IS NULL AND @original_Quantity_ IS NULL)) AND (([OrderDate] = @original_OrderDate) OR ([OrderDate] IS NULL AND @original_OrderDate IS NULL))" ConflictDetection="CompareAllValues" OldValuesParameterFormatString="original_{0}">
            <DeleteParameters>
                <asp:Parameter Name="original_OrderID" Type="Int32" />
                <asp:Parameter Name="original_ProductName" Type="String" />
                <asp:Parameter Name="original_Username" Type="String" />
                <asp:Parameter Name="original_Address" Type="String" />
                <asp:Parameter Name="original_PhoneNumber" Type="String" />
                <asp:Parameter Name="original_Quantity_" Type="Int32" />
                <asp:Parameter Name="original_OrderDate" Type="DateTime" />
            </DeleteParameters>
            <InsertParameters>
                <asp:Parameter Name="ProductName" Type="String" />
                <asp:Parameter Name="Username" Type="String" />
                <asp:Parameter Name="Address" Type="String" />
                <asp:Parameter Name="PhoneNumber" Type="String" />
                <asp:Parameter Name="Quantity_" Type="Int32" />
                <asp:Parameter Name="OrderDate" Type="DateTime" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="ProductName" Type="String" />
                <asp:Parameter Name="Username" Type="String" />
                <asp:Parameter Name="Address" Type="String" />
                <asp:Parameter Name="PhoneNumber" Type="String" />
                <asp:Parameter Name="Quantity_" Type="Int32" />
                <asp:Parameter Name="OrderDate" Type="DateTime" />
                <asp:Parameter Name="original_OrderID" Type="Int32" />
                <asp:Parameter Name="original_ProductName" Type="String" />
                <asp:Parameter Name="original_Username" Type="String" />
                <asp:Parameter Name="original_Address" Type="String" />
                <asp:Parameter Name="original_PhoneNumber" Type="String" />
                <asp:Parameter Name="original_Quantity_" Type="Int32" />
                <asp:Parameter Name="original_OrderDate" Type="DateTime" />
            </UpdateParameters>
        </asp:SqlDataSource>
        <center>
            <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConflictDetection="CompareAllValues" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" DeleteCommand="DELETE FROM [Orderss] WHERE [OrderID] = @original_OrderID AND (([ProductName] = @original_ProductName) OR ([ProductName] IS NULL AND @original_ProductName IS NULL)) AND (([Username] = @original_Username) OR ([Username] IS NULL AND @original_Username IS NULL)) AND (([Address] = @original_Address) OR ([Address] IS NULL AND @original_Address IS NULL)) AND (([PhoneNumber] = @original_PhoneNumber) OR ([PhoneNumber] IS NULL AND @original_PhoneNumber IS NULL)) AND (([Quantity ] = @original_Quantity_) OR ([Quantity ] IS NULL AND @original_Quantity_ IS NULL)) AND (([OrderDate] = @original_OrderDate) OR ([OrderDate] IS NULL AND @original_OrderDate IS NULL))" InsertCommand="INSERT INTO [Orderss] ([ProductName], [Username], [Address], [PhoneNumber], [Quantity ], [OrderDate]) VALUES (@ProductName, @Username, @Address, @PhoneNumber, @Quantity_, @OrderDate)" OldValuesParameterFormatString="original_{0}" SelectCommand="SELECT * FROM [Orderss]" UpdateCommand="UPDATE [Orderss] SET [ProductName] = @ProductName, [Username] = @Username, [Address] = @Address, [PhoneNumber] = @PhoneNumber, [Quantity ] = @Quantity_, [OrderDate] = @OrderDate WHERE [OrderID] = @original_OrderID AND (([ProductName] = @original_ProductName) OR ([ProductName] IS NULL AND @original_ProductName IS NULL)) AND (([Username] = @original_Username) OR ([Username] IS NULL AND @original_Username IS NULL)) AND (([Address] = @original_Address) OR ([Address] IS NULL AND @original_Address IS NULL)) AND (([PhoneNumber] = @original_PhoneNumber) OR ([PhoneNumber] IS NULL AND @original_PhoneNumber IS NULL)) AND (([Quantity ] = @original_Quantity_) OR ([Quantity ] IS NULL AND @original_Quantity_ IS NULL)) AND (([OrderDate] = @original_OrderDate) OR ([OrderDate] IS NULL AND @original_OrderDate IS NULL))">
                <DeleteParameters>
                    <asp:Parameter Name="original_OrderID" Type="Int32" />
                    <asp:Parameter Name="original_ProductName" Type="String" />
                    <asp:Parameter Name="original_Username" Type="String" />
                    <asp:Parameter Name="original_Address" Type="String" />
                    <asp:Parameter Name="original_PhoneNumber" Type="String" />
                    <asp:Parameter Name="original_Quantity_" Type="Int32" />
                    <asp:Parameter Name="original_OrderDate" Type="DateTime" />
                </DeleteParameters>
                <InsertParameters>
                    <asp:Parameter Name="ProductName" Type="String" />
                    <asp:Parameter Name="Username" Type="String" />
                    <asp:Parameter Name="Address" Type="String" />
                    <asp:Parameter Name="PhoneNumber" Type="String" />
                    <asp:Parameter Name="Quantity_" Type="Int32" />
                    <asp:Parameter Name="OrderDate" Type="DateTime" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="ProductName" Type="String" />
                    <asp:Parameter Name="Username" Type="String" />
                    <asp:Parameter Name="Address" Type="String" />
                    <asp:Parameter Name="PhoneNumber" Type="String" />
                    <asp:Parameter Name="Quantity_" Type="Int32" />
                    <asp:Parameter Name="OrderDate" Type="DateTime" />
                    <asp:Parameter Name="original_OrderID" Type="Int32" />
                    <asp:Parameter Name="original_ProductName" Type="String" />
                    <asp:Parameter Name="original_Username" Type="String" />
                    <asp:Parameter Name="original_Address" Type="String" />
                    <asp:Parameter Name="original_PhoneNumber" Type="String" />
                    <asp:Parameter Name="original_Quantity_" Type="Int32" />
                    <asp:Parameter Name="original_OrderDate" Type="DateTime" />
                </UpdateParameters>
            </asp:SqlDataSource>
            <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" DataSourceID="SqlDataSource2" CssClass="custom-gridview"  Width="50%" CellPadding="4" ForeColor="#333333" GridLines="None">
            <AlternatingRowStyle BackColor="White" />
                <Columns>
                    <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" ShowSelectButton="True" />
                </Columns>
            <FooterStyle BackColor="#990000" Font-Bold="True" ForeColor="White" />
            <HeaderStyle BackColor="#990000" Font-Bold="True" ForeColor="White" />
            <PagerStyle BackColor="#FFCC66" ForeColor="#333333" HorizontalAlign="Center" />
            <RowStyle BackColor="#FFFBD6" ForeColor="#333333" />
            <SelectedRowStyle BackColor="#FFCC66" ForeColor="Navy" Font-Bold="True" />
            <SortedAscendingCellStyle BackColor="#FDF5AC" />
            <SortedAscendingHeaderStyle BackColor="#4D0000" />
            <SortedDescendingCellStyle BackColor="#FCF6C0" />
            <SortedDescendingHeaderStyle BackColor="#820000" />
        </asp:GridView></center> 
        <footer>
            <h1>&copy; 2024 Pet Pamper Pro</h1>
        </footer>
    </form>
</body>
</html>
