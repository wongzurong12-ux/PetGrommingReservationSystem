<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ServiceDetails.aspx.cs" Inherits="Pet_Grooming_Appointment_Reservation_System.ServiceDetails" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Add Service</title>
    <link rel="stylesheet" type="text/css" href="serviceDetails.css" />
</head>
<body>
    <form id="form1" runat="server">
        <asp:Button ID="back" runat="server" Text="Back" PostBackUrl="AdminPage.aspx" />  
        <Center><h2 style="color:aliceblue;">Service Details</h2></Center>
       <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" DeleteCommand="DELETE FROM [Service] WHERE [ServiceID] = @ServiceID" InsertCommand="INSERT INTO [Service] ([ServiceName], [VideoSource], [Description]) VALUES (@ServiceName, @VideoSource, @Description)" SelectCommand="SELECT * FROM [Service]" UpdateCommand="UPDATE [Service] SET [ServiceName] = @ServiceName, [VideoSource] = @VideoSource, [Description] = @Description WHERE [ServiceID] = @ServiceID">
     <DeleteParameters>
         <asp:Parameter Name="ServiceID" Type="Int32" />
     </DeleteParameters>
     <InsertParameters>
         <asp:Parameter Name="ServiceName" Type="String" />
         <asp:Parameter Name="VideoSource" Type="String" />
         <asp:Parameter Name="Description" Type="String" />
     </InsertParameters>
     <UpdateParameters>
         <asp:Parameter Name="ServiceName" Type="String" />
         <asp:Parameter Name="VideoSource" Type="String" />
         <asp:Parameter Name="Description" Type="String" />
         <asp:Parameter Name="ServiceID" Type="Int32" />
     </UpdateParameters>
 </asp:SqlDataSource>
 <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" CellPadding="4" DataSourceID="SqlDataSource1" ForeColor="#333333" GridLines="None">
     <AlternatingRowStyle BackColor="White" />
     <Columns>
         <asp:CommandField ShowSelectButton="True" />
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
    </form>
</body>
</html>
