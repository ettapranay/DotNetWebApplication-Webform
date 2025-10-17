<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="frm12EvenOddNumberAnd15Voter.aspx.cs" Inherits="MyWebApp1.frmEvenOddNumber" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 30%;
            border: 4px solid #000000;
        }
        .auto-style2 {
            text-align: center;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table align="center" class="auto-style1">
                <tr>
                    <td class="auto-style2" colspan="2">Check Even Or Odd</td>
                </tr>
                <tr>
                    <td>Enter Number:</td>
                    <td>
                        <asp:TextBox ID="txtEvenOdd" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td>Enter Voter Age:</td>
                    <td>
                        <asp:TextBox ID="txtVoterAge" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td>
                        <asp:Button ID="btnSubmit" runat="server" OnClick="btnSubmit_Click" Text="Submit" />
                    </td>
                    <td>
                        <asp:Label ID="lblVoter" runat="server"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style2" colspan="2">
                        <asp:Button ID="btnCheck" runat="server" OnClick="btnCheck_Click" Text="Check" />
                    </td>
                </tr>
                <tr>
                    <td class="auto-style2" colspan="2">
                        <asp:Label ID="lblCheck" runat="server"></asp:Label>
                    </td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
