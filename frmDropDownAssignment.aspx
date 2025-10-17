<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="frmDropDownAssignment.aspx.cs" Inherits="MyWebApp1.frmDropDownAssignment" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 50%;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table class="auto-style1">
                <tr>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>
                        <asp:DropDownList ID="ddlCapitals" runat="server">
                            <asp:ListItem>New Delhi</asp:ListItem>
                            <asp:ListItem>Colombo</asp:ListItem>
                            <asp:ListItem>Khatmandu</asp:ListItem>
                            <asp:ListItem>Dhaka</asp:ListItem>
                            <asp:ListItem>Islamabad</asp:ListItem>
                        </asp:DropDownList>
                    </td>
                    <td>
                        <asp:TextBox ID="txtCapital" runat="server"></asp:TextBox>
                    </td>
                    <td>
                        <asp:Button ID="btnSET" runat="server" OnClick="btnSET_Click" Text="SET" />
                    </td>
                    <td>
                        <asp:Label ID="lblmsg" runat="server"></asp:Label>
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>
                        <asp:DropDownList ID="ddlvegetables" runat="server">
                            <asp:ListItem>Carrot</asp:ListItem>
                            <asp:ListItem>Broccoli</asp:ListItem>
                            <asp:ListItem>Spinach</asp:ListItem>
                            <asp:ListItem>Potato</asp:ListItem>
                            <asp:ListItem>Cucumber</asp:ListItem>
                        </asp:DropDownList>
                    </td>
                    <td>&nbsp;</td>
                    <td>
                        <asp:Label ID="lblitemveg" runat="server"></asp:Label>
                    </td>
                    <td>
                        <asp:Label ID="lblnoveg" runat="server"></asp:Label>
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>
                        <asp:DropDownList ID="ddlfruits" runat="server">
                            <asp:ListItem>Apple</asp:ListItem>
                            <asp:ListItem>Banana</asp:ListItem>
                            <asp:ListItem>Mango</asp:ListItem>
                            <asp:ListItem>Orange</asp:ListItem>
                            <asp:ListItem>Strawberry</asp:ListItem>
                        </asp:DropDownList>
                    </td>
                    <td>&nbsp;</td>
                    <td>
                        <asp:Label ID="lblitemfruits" runat="server"></asp:Label>
                    </td>
                    <td>
                        <asp:Label ID="lblnofruits" runat="server"></asp:Label>
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>
                        <asp:DropDownList ID="ddlflowers" runat="server">
                            <asp:ListItem>Rose</asp:ListItem>
                            <asp:ListItem>Tulip</asp:ListItem>
                            <asp:ListItem>Lily</asp:ListItem>
                            <asp:ListItem>Sunflower</asp:ListItem>
                            <asp:ListItem>Orchid</asp:ListItem>
                        </asp:DropDownList>
                    </td>
                    <td>&nbsp;</td>
                    <td>
                        <asp:Label ID="lblitemflowers" runat="server"></asp:Label>
                    </td>
                    <td>
                        <asp:Label ID="lblnoflowers" runat="server"></asp:Label>
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>
                        <asp:Button ID="btnDone" runat="server" OnClick="btnDone_Click" Text="Done" />
                    </td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
