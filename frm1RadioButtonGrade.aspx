<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="frm1RadioButtonGrade.aspx.cs" Inherits="MyWebApp1.frmRadioButtonGrade" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 40%;
        }
        .auto-style2 {
            text-align: center;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <table align="center" class="auto-style1">
            <tr>
                <td class="auto-style2" colspan="2"><strong>Grade</strong></td>
            </tr>
            <tr>
                <td>Input the grade:</td>
                <td>
                    <asp:RadioButton ID="rdbExcellent" runat="server" GroupName="grade" Text="Excellent" ValidationGroup="grade" />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                    <asp:RadioButton ID="rdbVeryGood" runat="server" GroupName="grade" Text="Very Good" ValidationGroup="grade" />
&nbsp;&nbsp;&nbsp;
                    <asp:RadioButton ID="rdbGood" runat="server" GroupName="grade" Text="Good" ValidationGroup="grade" />
                </td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td>
                    <asp:RadioButton ID="rdbAverage" runat="server" GroupName="grade" Text="Average" ValidationGroup="grade" />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                    <asp:RadioButton ID="rdbFail" runat="server" GroupName="grade" Text="Fail" ValidationGroup="grade" />
                </td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td class="auto-style2" colspan="2">
                    <asp:Button ID="btnSubmit" runat="server" OnClick="btnSubmit_Click" Text="submit" />
                </td>
            </tr>
            <tr>
                <td class="auto-style2" colspan="2">
                    <asp:Label ID="lblMessage" runat="server"></asp:Label>
                </td>
            </tr>
        </table>
        <div>
        </div>
    </form>
</body>
</html>
