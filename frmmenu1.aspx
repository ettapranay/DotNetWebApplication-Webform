<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="frmmenu1.aspx.cs" Inherits="MyWebApp1.frmmenu1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:Menu ID="Menu1" runat="server" Orientation="Horizontal">
                <Items>
                    <asp:MenuItem NavigateUrl="~/frmmenu.aspx" Text="menu" Value="menu"></asp:MenuItem>
                    <asp:MenuItem NavigateUrl="~/frmmenu1.aspx" Text="menu1" Value="menu1"></asp:MenuItem>
                    <asp:MenuItem NavigateUrl="~/frmmenu2.aspx" Text="menu2" Value="menu2"></asp:MenuItem>
                </Items>
            </asp:Menu>
            <br />
            menu1</div>
    </form>
</body>
</html>
