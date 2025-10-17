<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="frmFirstForm.aspx.cs" Inherits="MyWebApp1.frmFirstForm" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:Label ID="Label1" runat="server" Text="First Name"></asp:Label>
            <asp:TextBox ID="txtFirstName" runat="server"></asp:TextBox>
        </div>
        <div>&nbsp;</div>
        <div>&nbsp;<asp:Label ID="Label2" runat="server" Text="Last Name"></asp:Label>
            <asp:TextBox ID="txtSecondName" runat="server"></asp:TextBox>
        </div>
    </form>
</body>
</html>
