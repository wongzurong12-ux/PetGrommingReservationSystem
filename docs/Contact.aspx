<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="Webassignment.Contact" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <link rel="stylesheet" type="text/css" href="Contact.css" />
    <style>
    .error {
        color: red;
    }
        .auto-style1 {
            color: red;
            padding: 5px;
        }
    </style>
    <div class="container">
        <div class="left"></div>
        <div class="right">
            <div class="Box">
                <div class="backBox">
                    <asp:Button ID="Back" runat="server" Text="Back" PostBackUrl="~/Home.aspx" />
                </div>
                <h3>Contact Us</h3>
                <asp:Label ID="lblName" runat="server"><p>Username:</p></asp:Label>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtName" CssClass="error" Display="Dynamic" ErrorMessage="Username is required">*</asp:RequiredFieldValidator>
                <asp:TextBox ID="txtName" runat="server"></asp:TextBox>

                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtEmail" CssClass="error" Display="Dynamic" ErrorMessage="Email is required">*</asp:RequiredFieldValidator><asp:Label ID="lblEmail" runat="server"><p>Email:</p></asp:Label>

                <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>
                
                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Message is required" ControlToValidate="txtMessage" CssClass="error" Display="Dynamic">*</asp:RequiredFieldValidator><asp:Label ID="lblMessage" runat="server"><p>Message:</p></asp:Label>
                <asp:TextBox ID="txtMessage" runat="server" textMode="MultiLine" CssClass="messageBox"></asp:TextBox>
               <asp:Button ID="btnSubmit" runat="server" Text="Submit" OnClick="btnSubmit_Click" />

             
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
            <asp:ValidationSummary ID="ValidationSummary1" runat="server" CssClass="auto-style1" Width="424px" />
        </div>
     </div>
</asp:Content>

