<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StaffDetails.aspx.cs" Inherits="Pet_Grooming_Appointment_Reservation_System.StaffDetails" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Add Staff</title>
    <link rel="stylesheet" type="text/css" href="staffDetails.css" />
</head>
<body>
    <form id="form1" runat="server">
        <table>
            <asp:Button ID="back" runat="server" Text="Back" PostBackUrl="AdminPage.aspx" />  
            <tr>
                <td style="vertical-align: top;">
                    <div class="form-container">
                        <div class="auto-style3">
                            <h4>Add New Staff</h4>
                            <!-- Staff Form -->
                            <asp:TextBox ID="txtStaffName" runat="server" placeholder="Staff Name"></asp:TextBox><br />
                            <br />
                            <asp:TextBox ID="txtStaffRole" runat="server" placeholder="Staff Role"></asp:TextBox><br />
                            <br />
                            <asp:TextBox ID="txtStaffEmail" runat="server" placeholder="Staff Email"></asp:TextBox><br />
                            <br />
                            <asp:TextBox ID="txtStaffPhone" runat="server" placeholder="Staff Phone"></asp:TextBox><br />
                            <br />
                             <asp:TextBox ID="txtStaffPassword" runat="server" placeholder="Password"></asp:TextBox>
                        </div>
                        <asp:Button ID="btnAddStaff" runat="server" Text="Add Staff" OnClick="btnAddStaff_Click" />
                    </div>
                </td>
            </tr>
        </table>
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" DeleteCommand="DELETE FROM [Staff] WHERE [StaffID] = @StaffID" InsertCommand="INSERT INTO [Staff] ([Name], [Role], [Email], [Phone], [Password]) VALUES (@Name, @Role, @Email, @Phone, @Password)" SelectCommand="SELECT * FROM [Staff]" UpdateCommand="UPDATE [Staff] SET [Name] = @Name, [Role] = @Role, [Email] = @Email, [Phone] = @Phone, [Password] = @Password WHERE [StaffID] = @StaffID">
            <DeleteParameters>
                <asp:Parameter Name="StaffID" Type="Int32" />
            </DeleteParameters>
            <InsertParameters>
                <asp:Parameter Name="Name" Type="String" />
                <asp:Parameter Name="Role" Type="String" />
                <asp:Parameter Name="Email" Type="String" />
                <asp:Parameter Name="Phone" Type="String" />
                <asp:Parameter Name="Password" Type="String" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="Name" Type="String" />
                <asp:Parameter Name="Role" Type="String" />
                <asp:Parameter Name="Email" Type="String" />
                <asp:Parameter Name="Phone" Type="String" />
                <asp:Parameter Name="Password" Type="String" />
                <asp:Parameter Name="StaffID" Type="Int32" />
            </UpdateParameters>
        </asp:SqlDataSource>
        <center>
            <h2 style="color:white; font-size:28px;">Staff Details</h2>
       
        <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" CellPadding="4" DataKeyNames="StaffID" DataSourceID="SqlDataSource1" ForeColor="#333333" GridLines="None">
            <AlternatingRowStyle BackColor="White" />
            <Columns>
                <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" ShowSelectButton="True" />
                <asp:BoundField DataField="StaffID" HeaderText="StaffID" InsertVisible="False" ReadOnly="True" SortExpression="StaffID" />
                <asp:BoundField DataField="Name" HeaderText="Name" SortExpression="Name" />
                <asp:BoundField DataField="Role" HeaderText="Role" SortExpression="Role" />
                <asp:BoundField DataField="Email" HeaderText="Email" SortExpression="Email" />
                <asp:BoundField DataField="Phone" HeaderText="Phone" SortExpression="Phone" />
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
        </asp:GridView>
             </center>
    </form>
</body>
</html>
