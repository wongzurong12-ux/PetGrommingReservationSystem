<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="UserDetails.aspx.cs" Inherits="Pet_Grooming_Appointment_Reservation_System.UserDetails" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Add User</title>
    <link rel="stylesheet" type="text/css" href="userDetails.css" />
</head>
<body>
    <form id="form1" runat="server">
        <asp:Button ID="back" runat="server" Text="Back" PostBackUrl="AdminPage.aspx" />  
        <table>
            <tr>
                <td style="vertical-align: top;">
                    <div class="form-container">
                        <div class="auto-style2">
                            <h3>Add New User</h3>
                            <!-- User Form -->
                             <asp:TextBox ID="txtName" runat="server" placeholder="Name"></asp:TextBox><br />
 <br />
                            
                            <asp:TextBox ID="txtUserAddress" runat="server" placeholder="Address"></asp:TextBox><br />
                            <br />
                            <asp:TextBox ID="txtUserGender" runat="server" placeholder="Gender"></asp:TextBox><br />
                            <br />
                            <asp:TextBox ID="txtUserPhone" runat="server" placeholder="Phone"></asp:TextBox><br />
                            <br />
                            <asp:TextBox ID="txtUserEmail" runat="server" placeholder="Email"></asp:TextBox><br />
                            <br />
                            <asp:TextBox ID="txtUserName" runat="server" placeholder="Username"></asp:TextBox><br />
<br />
                            <asp:TextBox ID="txtUserPassword" runat="server" placeholder="Password"></asp:TextBox>
                        </div>
                        <br /><br /><br /><br />
                        <asp:Button ID="btnAddUser" runat="server" Text="Add User" OnClick="btnAddUser_Click1" />
                    </div>
                </td>
            </tr>
        </table>
        <center>
            <h2 style="color:white; font-size:28px;">User Details</h2>
           <asp:GridView ID="GridView1" runat="server" DataSourceID="SqlDataSource1" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" DataKeyNames="Id" CellPadding="4" ForeColor="#333333" GridLines="None">
               <AlternatingRowStyle BackColor="White" />
       <Columns>
           <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" ShowSelectButton="True" />
           <asp:BoundField DataField="Id" HeaderText="Id" InsertVisible="False" ReadOnly="True" SortExpression="Id" />
           <asp:BoundField DataField="Name" HeaderText="Name" SortExpression="Name" />
           <asp:BoundField DataField="Address" HeaderText="Address" SortExpression="Address" />
           <asp:BoundField DataField="Gender" HeaderText="Gender" SortExpression="Gender" />
           <asp:BoundField DataField="Phone" HeaderText="Phone" SortExpression="Phone" />
           <asp:BoundField DataField="Email" HeaderText="Email" SortExpression="Email" />
           <asp:BoundField DataField="Username" HeaderText="Username" SortExpression="Username" />
           <asp:BoundField DataField="Password" HeaderText="Password" SortExpression="Password" />
       </Columns>
               <FooterStyle BackColor="#990000" Font-Bold="True" ForeColor="White" />
               <HeaderStyle BackColor="#990000" Font-Bold="True" ForeColor="White" />
               <PagerStyle BackColor="#FFCC66" ForeColor="#333333" HorizontalAlign="Center" />
               <RowStyle BackColor="#FFFBD6" ForeColor="#333333" />
               <SelectedRowStyle BackColor="#FFCC66" Font-Bold="True" ForeColor="Navy" />
               <SortedAscendingCellStyle BackColor="#FDF5AC" />
               <SortedAscendingHeaderStyle BackColor="#4D0000" />
               <SortedDescendingCellStyle BackColor="#FCF6C0" />
               <SortedDescendingHeaderStyle BackColor="#820000" />
             
   </asp:GridView>  </center>
    </form>

    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" DeleteCommand="DELETE FROM [Customer] WHERE [Id] = @Id" InsertCommand="INSERT INTO [Customer] ([Name], [Address], [Gender], [Phone], [Email], [Username], [Password]) VALUES (@Name, @Address, @Gender, @Phone, @Email, @Username, @Password)" SelectCommand="SELECT * FROM [Customer]" UpdateCommand="UPDATE [Customer] SET [Name] = @Name, [Address] = @Address, [Gender] = @Gender, [Phone] = @Phone, [Email] = @Email, [Username] = @Username, [Password] = @Password WHERE [Id] = @Id">
        <DeleteParameters>
            <asp:Parameter Name="Id" Type="Int32" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="Name" Type="String" />
            <asp:Parameter Name="Address" Type="String" />
            <asp:Parameter Name="Gender" Type="String" />
            <asp:Parameter Name="Phone" Type="String" />
            <asp:Parameter Name="Email" Type="String" />
            <asp:Parameter Name="Username" Type="String" />
            <asp:Parameter Name="Password" Type="String" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="Name" Type="String" />
            <asp:Parameter Name="Address" Type="String" />
            <asp:Parameter Name="Gender" Type="String" />
            <asp:Parameter Name="Phone" Type="String" />
            <asp:Parameter Name="Email" Type="String" />
            <asp:Parameter Name="Username" Type="String" />
            <asp:Parameter Name="Password" Type="String" />
            <asp:Parameter Name="Id" Type="Int32" />
        </UpdateParameters>
    </asp:SqlDataSource>
 
</body>
</html>
