<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="StaffPage.aspx.cs" Inherits="Pet_Grooming_Appointment_Reservation_System.StaffPage" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Staff Page</title>
    <link rel="stylesheet" href="https://maxst.icons8.com/vue-static/landings/line-awesome/line-awesome/1.3.0/css/line-awesome.min.css" />
    <link rel="stylesheet" type="text/css" href="StaffPage.css" />
</head>
<body>
    <header>
        <div class="logo">
            <asp:Image ID="Image2" runat="server" ImageUrl="~/Image/logo.png" Width="10%" /><p style="color: aqua;">Pet Pamper Pro</p>
        </div>
        <nav>
            <ul>
                <li><a href="PurchaseHistory.aspx">Purchase History</a></li>
                <li id="welcomeMessage" runat="server"></li> <!-- Placeholder for welcome message -->
                  <li><a href="StaffLogin.aspx">Log Out</a></li>
            </ul>
        </nav>
    </header>
    <form id="form1" runat="server">
        <main>
            <div class="cards">
                <!-- Cards content -->
            </div>
        </main>
        <h4>Appointment History</h4>
        <!-- Table content -->
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" DeleteCommand="DELETE FROM [Appointments] WHERE [id] = @original_id AND (([Name] = @original_Name) OR ([Name] IS NULL AND @original_Name IS NULL)) AND (([Phone] = @original_Phone) OR ([Phone] IS NULL AND @original_Phone IS NULL)) AND (([Email] = @original_Email) OR ([Email] IS NULL AND @original_Email IS NULL)) AND (([PetName] = @original_PetName) OR ([PetName] IS NULL AND @original_PetName IS NULL)) AND (([PetType] = @original_PetType) OR ([PetType] IS NULL AND @original_PetType IS NULL)) AND (([AppointmentDate] = @original_AppointmentDate) OR ([AppointmentDate] IS NULL AND @original_AppointmentDate IS NULL)) AND (([AdditionalDetails] = @original_AdditionalDetails) OR ([AdditionalDetails] IS NULL AND @original_AdditionalDetails IS NULL)) AND (([FirstTime] = @original_FirstTime) OR ([FirstTime] IS NULL AND @original_FirstTime IS NULL)) AND (([SelectedServices] = @original_SelectedServices) OR ([SelectedServices] IS NULL AND @original_SelectedServices IS NULL))" InsertCommand="INSERT INTO [Appointments] ([Name], [Phone], [Email], [PetName], [PetType], [AppointmentDate], [AdditionalDetails], [FirstTime], [SelectedServices]) VALUES (@Name, @Phone, @Email, @PetName, @PetType, @AppointmentDate, @AdditionalDetails, @FirstTime, @SelectedServices)" SelectCommand="SELECT * FROM [Appointments]" UpdateCommand="UPDATE [Appointments] SET [Name] = @Name, [Phone] = @Phone, [Email] = @Email, [PetName] = @PetName, [PetType] = @PetType, [AppointmentDate] = @AppointmentDate, [AdditionalDetails] = @AdditionalDetails, [FirstTime] = @FirstTime, [SelectedServices] = @SelectedServices WHERE [id] = @original_id AND (([Name] = @original_Name) OR ([Name] IS NULL AND @original_Name IS NULL)) AND (([Phone] = @original_Phone) OR ([Phone] IS NULL AND @original_Phone IS NULL)) AND (([Email] = @original_Email) OR ([Email] IS NULL AND @original_Email IS NULL)) AND (([PetName] = @original_PetName) OR ([PetName] IS NULL AND @original_PetName IS NULL)) AND (([PetType] = @original_PetType) OR ([PetType] IS NULL AND @original_PetType IS NULL)) AND (([AppointmentDate] = @original_AppointmentDate) OR ([AppointmentDate] IS NULL AND @original_AppointmentDate IS NULL)) AND (([AdditionalDetails] = @original_AdditionalDetails) OR ([AdditionalDetails] IS NULL AND @original_AdditionalDetails IS NULL)) AND (([FirstTime] = @original_FirstTime) OR ([FirstTime] IS NULL AND @original_FirstTime IS NULL)) AND (([SelectedServices] = @original_SelectedServices) OR ([SelectedServices] IS NULL AND @original_SelectedServices IS NULL))" ConflictDetection="CompareAllValues" OldValuesParameterFormatString="original_{0}">
            <DeleteParameters>
                <asp:Parameter Name="original_id" Type="Int32" />
                <asp:Parameter Name="original_Name" Type="String" />
                <asp:Parameter Name="original_Phone" Type="String" />
                <asp:Parameter Name="original_Email" Type="String" />
                <asp:Parameter Name="original_PetName" Type="String" />
                <asp:Parameter Name="original_PetType" Type="String" />
                <asp:Parameter DbType="Date" Name="original_AppointmentDate" />
                <asp:Parameter Name="original_AdditionalDetails" Type="String" />
                <asp:Parameter Name="original_FirstTime" Type="String" />
                <asp:Parameter Name="original_SelectedServices" Type="String" />
            </DeleteParameters>
            <InsertParameters>
                <asp:Parameter Name="Name" Type="String" />
                <asp:Parameter Name="Phone" Type="String" />
                <asp:Parameter Name="Email" Type="String" />
                <asp:Parameter Name="PetName" Type="String" />
                <asp:Parameter Name="PetType" Type="String" />
                <asp:Parameter DbType="Date" Name="AppointmentDate" />
                <asp:Parameter Name="AdditionalDetails" Type="String" />
                <asp:Parameter Name="FirstTime" Type="String" />
                <asp:Parameter Name="SelectedServices" Type="String" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="Name" Type="String" />
                <asp:Parameter Name="Phone" Type="String" />
                <asp:Parameter Name="Email" Type="String" />
                <asp:Parameter Name="PetName" Type="String" />
                <asp:Parameter Name="PetType" Type="String" />
                <asp:Parameter DbType="Date" Name="AppointmentDate" />
                <asp:Parameter Name="AdditionalDetails" Type="String" />
                <asp:Parameter Name="FirstTime" Type="String" />
                <asp:Parameter Name="SelectedServices" Type="String" />
                <asp:Parameter Name="original_id" Type="Int32" />
                <asp:Parameter Name="original_Name" Type="String" />
                <asp:Parameter Name="original_Phone" Type="String" />
                <asp:Parameter Name="original_Email" Type="String" />
                <asp:Parameter Name="original_PetName" Type="String" />
                <asp:Parameter Name="original_PetType" Type="String" />
                <asp:Parameter DbType="Date" Name="original_AppointmentDate" />
                <asp:Parameter Name="original_AdditionalDetails" Type="String" />
                <asp:Parameter Name="original_FirstTime" Type="String" />
                <asp:Parameter Name="original_SelectedServices" Type="String" />
            </UpdateParameters>
        </asp:SqlDataSource>
        <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" CellPadding="4" DataSourceID="SqlDataSource1" ForeColor="#333333" GridLines="None">
            <AlternatingRowStyle BackColor="White" />
            <Columns>
                <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" ShowSelectButton="True" />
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
        <footer>
            <h1>&copy; 2024 Pet Pamper Pro</h1>
        </footer>
    </form>
</body>
</html>
