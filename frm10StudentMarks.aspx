<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="frm10StudentMarks.aspx.cs" Inherits="MyWebApp1.frmStudentMarks" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 30%;
            border: 1px solid #00FFFF;
            background-color:lightblue;
            margin:auto
            
        }
        .auto-style2 {
            height: 99px;
            color:blueviolet;
            background-color:bisque;
            text-align: center;

        }
        .auto-style5 {
            width: 1082px;
            text-align: center;
        }
        .auto-style6 {
            width: 1082px;
            text-align: center;
            height: 26px;
        }
        .auto-style7 {
            height: 26px;
            width: 850px;
            text-align: center;
        }
        .auto-style8 {
            width: 850px;
            text-align: center;
        }
        .auto-style10 {
            color: #FFFFFF;
            background-color: #FF3300;
        }
        .auto-style11 {
            text-align: center;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table class="auto-style1">
                <tr>
                    <td class="auto-style2" colspan="2">
                        <h2><strong><span >STUDENT MARKS SHEET</span></strong></h2>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style5">Admission No</td>
                    <td class="auto-style8">
                        <asp:TextBox ID="TxtAdmissionNo" runat="server" ToolTip="Enter Admission No" MaxLength="10"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style5">Name</td>
                    <td class="auto-style8">
                        <asp:TextBox ID="TxtName" runat="server" ToolTip="Enter Name"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style5">Exam</td>
                    <td class="auto-style8">
                        <asp:DropDownList ID="DropDownExam" runat="server">
                            <asp:ListItem>FA1</asp:ListItem>
                            <asp:ListItem>FA2</asp:ListItem>
                            <asp:ListItem>Anuual</asp:ListItem>
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style5">&nbsp;</td>
                    <td class="auto-style8">&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style6">Telugu</td>
                    <td class="auto-style7">
                        <asp:TextBox ID="TxtTelugu" runat="server" ToolTip="Enter Telugu"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style5">Hindi</td>
                    <td class="auto-style8">
                        <asp:TextBox ID="TxtHindi" runat="server" ToolTip="Enter hindi"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style5">English</td>
                    <td class="auto-style8">
                        <asp:TextBox ID="TxtEnglish" runat="server" ToolTip="Enter English"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style5">Math</td>
                    <td class="auto-style8">
                        <asp:TextBox ID="TxtMath" runat="server" ToolTip="Enter math"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style5">Science</td>
                    <td class="auto-style8">
                        <asp:TextBox ID="TxtScience" runat="server" ToolTip="Enter Science"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style5">Social</td>
                    <td class="auto-style8">
                        <asp:TextBox ID="TxtSocial" runat="server" ToolTip="Enter Social"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style5">&nbsp;</td>
                    <td class="auto-style8">&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style5">Total</td>
                    <td class="auto-style8">
                        <asp:Label ID="lblTotal" runat="server"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style5">Percentage</td>
                    <td class="auto-style8">
                        <asp:Label ID="lblPercentage" runat="server"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style6">Grade</td>
                    <td class="auto-style7">
                        <asp:Label ID="lblGrade" runat="server"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style5">&nbsp;</td>
                    <td class="auto-style8">&nbsp;</td>
                </tr>
                <tr>
                    <td colspan="2" class="auto-style11">
                        <asp:Button ID="btnSubmit" runat="server" Text="Submit" CssClass="auto-style10" OnClick="btnSubmit_Click" style="height: 29px"  />
                    </td>
                </tr>
                <tr>
                    <td colspan="2" class="auto-style11">
                        <asp:Label ID="lblMessage" runat="server"></asp:Label>
                    </td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
