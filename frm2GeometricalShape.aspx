<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="frm2GeometricalShape.aspx.cs" Inherits="MyWebApp1.frmGeometricalShape" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 54%;
        }
        .auto-style2 {
            text-align: center;
        }
        .auto-style3 {
            height: 26px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table class="auto-style1">
                <tr>
                    <td class="auto-style2" colspan="2">AREA OF SHAPES</td>
                </tr>
                <tr>
                    <td>
                        <asp:RadioButton ID="rdbSquare" runat="server" GroupName="group" Text="SQUARE" />
                    </td>
                    <td>Side is
                        <asp:TextBox ID="txtside" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:RadioButton ID="rdbRectangle" runat="server" GroupName="group" Text="RECTANGLE" />
                    </td>
                    <td>Length is
                        <asp:TextBox ID="txtlength" runat="server"></asp:TextBox>
&nbsp;and breadth in
                        <asp:TextBox ID="txtbreadth" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:RadioButton ID="rdbTriangle" runat="server" GroupName="group" Text="TRIANGLE" />
                    </td>
                    <td>Length is
                        <asp:TextBox ID="txtlen" runat="server"></asp:TextBox>
&nbsp;and breadth in
                        <asp:TextBox ID="txtbread" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style3">
                        <asp:RadioButton ID="rdbCircle" runat="server" GroupName="group" Text="CIRCLE" />
                    </td>
                    <td class="auto-style3">Radius is&nbsp;
                        <asp:TextBox ID="txtradius" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style2" colspan="2">
                        <asp:Button ID="btnsubmit" runat="server" OnClick="btnsubmit_Click" Text="SUBMIT" />
                    </td>
                </tr>
                <tr>
                    <td class="auto-style2" colspan="2">
                        <asp:Label ID="lblmessage" runat="server"></asp:Label>
                    </td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
