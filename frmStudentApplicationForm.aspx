<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="frmStudentApplicationForm.aspx.cs" Inherits="MyWebApp1.frmStudentApplicationForm" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Student Application Form</title>
    <style type="text/css">
        .auto-style1 {
            width: 942px;
        }
        .auto-style2 {
            width: 355px;
        }
        .auto-style3 {
            text-align: center;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div style="margin: auto;" class="auto-style1">
            <h1 class="auto-style3">Student Application Form</h1>
            <p class="auto-style3">&nbsp;</p>
            <table>
                <tr>
                    <td class="auto-style2">
                        <h4>ID:</h4>
                    </td>
                    <td><asp:TextBox ID="txtID" runat="server"></asp:TextBox></td>
                    <td>
                        <asp:RequiredFieldValidator ID="rfvid" runat="server" ControlToValidate="txtID" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>
                    <td>
                        <asp:RegularExpressionValidator ID="reid" runat="server" ControlToValidate="txtID" ErrorMessage="Invalid Id" ForeColor="Red" ValidationExpression="^[A-Za-z0-9]+$"></asp:RegularExpressionValidator>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style2">
                        <h4>First Name:</h4>
                    </td>
                    <td><asp:TextBox ID="txtFirstName" runat="server"></asp:TextBox></td>
                    <td id="rfvFirstName">
                        <asp:RequiredFieldValidator ID="rfvFirstName" runat="server" ControlToValidate="txtFirstName" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>
                    <td id="rfvFirstName">
                        <asp:RegularExpressionValidator ID="reFirstName" runat="server" ControlToValidate="txtFirstName" ErrorMessage="Invalid chais in the FirstName" ForeColor="Red" ValidationExpression="^[A-Za-z]+$"></asp:RegularExpressionValidator>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style2">
                        <h4>Last Name:</h4>
                    </td>
                    <td><asp:TextBox ID="txtLastName" runat="server"></asp:TextBox></td>
                    <td>
                        <asp:RequiredFieldValidator ID="rfvlastName" runat="server" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>
                    <td>
                        <asp:RegularExpressionValidator ID="reLastName" runat="server" ControlToValidate="txtLastName" ErrorMessage="Invalid chars in the LastName" ForeColor="Red" ValidationExpression="^[A-Za-z]+$"></asp:RegularExpressionValidator>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style2">
                        <h4>DOB:</h4>
                    </td>
                    <td><asp:TextBox ID="txtDOB" runat="server" TextMode="Date"></asp:TextBox></td>
                    <td>
                        <asp:RequiredFieldValidator ID="rfvDOB" runat="server" ControlToValidate="txtDOB" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style2">
                        <h4>Gender:</h4>
                    </td>
                    <td>
                        <asp:RadioButton ID="rdbMale" Text="Male" GroupName="Gender" runat="server" />
                        <asp:RadioButton ID="rdbFemale" Text="Female" GroupName="Gender" runat="server" />
                    </td>
                    <td>
                        &nbsp;</td>
                    <td>
                        &nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style2">
                        <h4>Education Qualification:</h4>
                    </td>
                    <td><asp:TextBox ID="txtEducation" runat="server"></asp:TextBox></td>
                    <td>
                        <asp:RequiredFieldValidator ID="rfvEducation" runat="server" ControlToValidate="txtEducation" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style2">
                        <h4>Address 1:</h4>
                    </td>
                    <td><asp:TextBox ID="txtAddress1" runat="server"></asp:TextBox></td>
                    <td>
                        <asp:RequiredFieldValidator ID="rfvAddress1" runat="server" ControlToValidate="txtAddress1" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style2">
                        <h4>Address 2:</h4>
                    </td>
                    <td><asp:TextBox ID="txtAddress2" runat="server"></asp:TextBox></td>
                    <td>
                        <asp:RequiredFieldValidator ID="rfvAddress2" runat="server" ControlToValidate="txtAddress2" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style2">
                        <h4>State:</h4>
                    </td>
                    <td><asp:TextBox ID="txtState" runat="server"></asp:TextBox></td>
                    <td>
                        <asp:RequiredFieldValidator ID="rfvState" runat="server" ControlToValidate="txtState" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style2">
                        <h4>Country:</h4>
                    </td>
                    <td><asp:TextBox ID="txtCountry" runat="server"></asp:TextBox></td>
                    <td>
                        <asp:RequiredFieldValidator ID="rfvCountry" runat="server" ControlToValidate="txtCountry" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style2">
                        <h4>Courses Applied:</h4>
                    </td>
                    <td>
                        <asp:CheckBoxList ID="chkCourses" runat="server">
                            <asp:ListItem>Course 1</asp:ListItem>
                            <asp:ListItem>Course 2</asp:ListItem>
                            <asp:ListItem>Course 3</asp:ListItem>
                        </asp:CheckBoxList>
                    </td>
                    <td>
                        &nbsp;</td>
                    <td>
                        &nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style2">
                        <h4>Submitted Date:</h4>
                    </td>
                    <td><asp:TextBox ID="txtSubmittedDate" runat="server" TextMode="Date"></asp:TextBox></td>
                    <td>
                        <asp:RequiredFieldValidator ID="rfvSubmittedDate" runat="server" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style2">
                        <h4>Is Fulltime:</h4>
                    </td>
                    <td>
                        <asp:DropDownList ID="ddlIsFulltime" runat="server">
                            <asp:ListItem>-SELECT-</asp:ListItem>
                            <asp:ListItem Text="Yes" Value="Yes"></asp:ListItem>
                            <asp:ListItem Text="No" Value="No"></asp:ListItem>
                        </asp:DropDownList>
                    </td>
                    <td>
                        &nbsp;</td>
                    <td>
                        &nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style2">
                        <h4>Fee:</h4>
                    </td>
                    <td><asp:TextBox ID="txtFee" runat="server"></asp:TextBox></td>
                    <td>
                        <asp:RequiredFieldValidator ID="rfvFee" runat="server" ControlToValidate="txtFee" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td colspan="2" style="text-align: center;">
                        <asp:Button ID="btnSubmit" Text="Submit" runat="server" OnClick="btnSubmit_Click" />
                    </td>
                    <td style="text-align: center;">
                        &nbsp;</td>
                    <td style="text-align: center;">
                        &nbsp;</td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
