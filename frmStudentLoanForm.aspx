<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="frmStudentLoanForm.aspx.cs" Inherits="MyWebApp1.frmStudentLoanForm" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 61%;
        }
        .auto-style2 {
            text-align: center;
        }
        .auto-style3 {
            width: 719px;
        }
        .auto-style4 {
            width: 4271px;
        }
        .auto-style5 {
            height: 17px;
        }
        .auto-style6 {
            width: 719px;
            height: 17px;
        }
        .auto-style7 {
            width: 4271px;
            height: 17px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
        </div>
        <table align="center" class="auto-style1">
            <tr>
                <td colspan="4">
                    <h1 class="auto-style2">&nbsp;</h1>
                    <h1 class="auto-style2">
                        <asp:Label ID="Label1" runat="server" Text="Student Loan Application Form"></asp:Label>
                    </h1>
                    <p class="auto-style2">
                        &nbsp;</p>
                </td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td class="auto-style3">&nbsp;</td>
                <td>
                    <h4>
                        <asp:Label ID="Label12" runat="server" Text="Date"></asp:Label>
                    </h4>
                </td>
                <td class="auto-style4">
                    <h4>
                        <asp:TextBox ID="txtdate" runat="server" TextMode="Date"></asp:TextBox>
                    </h4>
                </td>
                <td>
                    <asp:RangeValidator ID="rvdate" runat="server" ControlToValidate="txtdate" ErrorMessage="Out of Range" ForeColor="Red" MaximumValue="06-01-2025" MinimumValue="01-01-2025"></asp:RangeValidator>
                </td>
            </tr>
            <tr>
                <td class="auto-style5">
                    <h4>
                        <asp:Label ID="Label2" runat="server" Text="Name"></asp:Label>
                    </h4>
                </td>
                <td class="auto-style6">
                    <asp:TextBox ID="txtName" runat="server"></asp:TextBox>
                </td>
                <td class="auto-style5">
                    <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                </td>
                <td class="auto-style7">
                    <asp:RegularExpressionValidator ID="reName" runat="server" ControlToValidate="txtName" ErrorMessage="Entered 0-9 or specific experssion so Please enter characters in the name" ForeColor="Red" ValidationExpression="^[A-Z a-z]+$"></asp:RegularExpressionValidator>
                </td>
                <td class="auto-style5"></td>
            </tr>
            <tr>
                <td>
                    <h4>
                        <asp:Label ID="Label3" runat="server" Text="Phone"></asp:Label>
                    </h4>
                </td>
                <td class="auto-style3">
                    <asp:TextBox ID="txtPhone" runat="server" MaxLength="10"></asp:TextBox>
                </td>
                <td>
                    <asp:RequiredFieldValidator ID="rfvphone" runat="server" ControlToValidate="txtPhone" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                </td>
                <td class="auto-style4">
                    <asp:RegularExpressionValidator ID="rephone" runat="server" ControlToValidate="txtPhone" ErrorMessage="Entered character or specific expression so please enter 0-9 numbers only" ForeColor="Red" ValidationExpression="^[+ - 0-9]+$"></asp:RegularExpressionValidator>
                </td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>
                    <h4>
                        <asp:Label ID="Label4" runat="server" Text="Email"></asp:Label>
                    </h4>
                </td>
                <td class="auto-style3">
                    <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>
                </td>
                <td>
                    <asp:RequiredFieldValidator ID="rfvemail" runat="server" ControlToValidate="txtEmail" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                </td>
                <td class="auto-style4">
                    <asp:RegularExpressionValidator ID="reemail" runat="server" ControlToValidate="txtEmail" EnableViewState="False" ErrorMessage="Enter @ email .com in Email" ForeColor="Red" ValidationExpression="^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$"></asp:RegularExpressionValidator>
                </td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>
                    <h4>
                        <asp:Label ID="Label5" runat="server" Text="Occupation"></asp:Label>
                    </h4>
                </td>
                <td class="auto-style3">
                    <asp:TextBox ID="txtOccupation" runat="server"></asp:TextBox>
                </td>
                <td>
                    <asp:RequiredFieldValidator ID="rfvoccupation" runat="server" ControlToValidate="txtOccupation" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                </td>
                <td class="auto-style4">
                    <asp:RegularExpressionValidator ID="reoccupation" runat="server" ControlToValidate="txtOccupation" ErrorMessage="Entered 0-9 or specific expression so please enter characters in the Occupation" ForeColor="Red" ValidationExpression="^[A-Z a-z]+$"></asp:RegularExpressionValidator>
                </td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>
                    <h4>
                        <asp:Label ID="Label6" runat="server" Text="Address"></asp:Label>
                    </h4>
                </td>
                <td class="auto-style3">
                    <asp:TextBox ID="txtAddress" runat="server"></asp:TextBox>
                </td>
                <td>
                    <asp:RequiredFieldValidator ID="rfvAdress" runat="server" ControlToValidate="txtAddress" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                </td>
                <td class="auto-style4">
                    <asp:RegularExpressionValidator ID="readdress" runat="server" ControlToValidate="txtAddress" ErrorMessage="Entered specific expression so please enter characters in the Address" ForeColor="Red" ValidationExpression="^[A-Z a-z 0-9 - : .]+$"></asp:RegularExpressionValidator>
                </td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>
                    <h4>
                        <asp:Label ID="Label7" runat="server" Text="City"></asp:Label>
                    </h4>
                </td>
                <td class="auto-style3">
                    <asp:TextBox ID="txtCity" runat="server"></asp:TextBox>
                </td>
                <td>
                    <asp:RequiredFieldValidator ID="rfvcity" runat="server" ControlToValidate="txtCity" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                </td>
                <td class="auto-style4">
                    <asp:RegularExpressionValidator ID="recity" runat="server" ControlToValidate="txtCity" ErrorMessage="Entered 0-9 or specific expression so please enter characters in the City" ForeColor="Red" ValidationExpression="^[A-Z a-z]+$"></asp:RegularExpressionValidator>
                </td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>
                    <h4>
                        <asp:Label ID="Label8" runat="server" Text="State"></asp:Label>
                    </h4>
                </td>
                <td class="auto-style3">
                    <asp:TextBox ID="txtState" runat="server"></asp:TextBox>
                </td>
                <td>
                    <asp:RequiredFieldValidator ID="rfvsate" runat="server" ControlToValidate="txtState" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
                </td>
                <td class="auto-style4">
                    <asp:RegularExpressionValidator ID="restate" runat="server" ControlToValidate="txtState" ErrorMessage="Entered 0-9 or specific expression so please enter characters in the Sate" ForeColor="Red" ValidationExpression="^[A-Z a-z]+$"></asp:RegularExpressionValidator>
                </td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>
                    <h4>
                        <asp:Label ID="Label13" runat="server" Text="Caste"></asp:Label>
                    </h4>
                </td>
                <td class="auto-style3">
                    <asp:DropDownList ID="ddlcaste" runat="server">
                        <asp:ListItem>-Select-</asp:ListItem>
                        <asp:ListItem>General</asp:ListItem>
                        <asp:ListItem>BC</asp:ListItem>
                        <asp:ListItem>SC</asp:ListItem>
                        <asp:ListItem>ST</asp:ListItem>
                        <asp:ListItem>Others</asp:ListItem>
                    </asp:DropDownList>
                </td>
                <td>
                    <asp:Label ID="lblcaste" runat="server" ForeColor="Red"></asp:Label>
                </td>
                <td class="auto-style4">&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>
                    <h4>
                        <asp:Label ID="Label9" runat="server" Text="Property Ownership"></asp:Label>
                    </h4>
                </td>
                <td class="auto-style3">
                    <asp:RadioButton ID="rdbOwned" runat="server" GroupName="Property" Text="Owned" />
                    <asp:RadioButton ID="rdbRented" runat="server" GroupName="Property" Text="Rented" />
                </td>
                <td>
                    <asp:Label ID="lblProperty" runat="server" ForeColor="Red"></asp:Label>
                </td>
                <td class="auto-style4">&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>
                    <h4>
                        <asp:Label ID="Label10" runat="server" Text="Type of Employment"></asp:Label>
                    </h4>
                </td>
                <td class="auto-style3">
                    <asp:RadioButton ID="rdbPermanent" runat="server" GroupName="type" Text="Permanent" />
                    <asp:RadioButton ID="rdbContract" runat="server" GroupName="type" Text="Contract" />
                    <asp:RadioButton ID="rdbTemporary" runat="server" GroupName="type" Text="Tempory" />
                    <asp:RadioButton ID="rdbSelfEmployed" runat="server" GroupName="type" Text="Self Employed" />
                </td>
                <td>
                    <asp:Label ID="lblemployment" runat="server" ForeColor="Red"></asp:Label>
                </td>
                <td class="auto-style4">&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>
                    <h4>
                        <asp:Label ID="lblmaritalsatus" runat="server" Text="Marital Status"></asp:Label>
                    </h4>
                </td>
                <td class="auto-style3">
                    <asp:RadioButton ID="rdbMarried" runat="server" GroupName="marital" Text="Married" />
                    <asp:RadioButton ID="rdbwidowed" runat="server" GroupName="marital" Text="Widowed" />
                    <asp:RadioButton ID="rdbDivorced" runat="server" GroupName="marital" Text="Divorced" />
                    <asp:RadioButton ID="rdbSingle" runat="server" GroupName="marital" Text="Single" />
                </td>
                <td>
                    <asp:Label ID="lblmarital" runat="server" ForeColor="Red"></asp:Label>
                </td>
                <td class="auto-style4">&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>
                    <h4>
                        <asp:Label ID="Label11" runat="server" Text="Gender"></asp:Label>
                    </h4>
                </td>
                <td class="auto-style3">
                    <asp:RadioButton ID="rdbFemale" runat="server" GroupName="gender" Text="Female" />
                    <asp:RadioButton ID="rdbMale" runat="server" GroupName="gender" Text="Male" />
                </td>
                <td>
                    <asp:Label ID="lblgender" runat="server" ForeColor="Red"></asp:Label>
                </td>
                <td class="auto-style4">&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td class="auto-style3">&nbsp;</td>
                <td>&nbsp;</td>
                <td class="auto-style4">&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td class="auto-style3">
                    <asp:Button ID="brnSubmit" runat="server" OnClick="brnSubmit_Click" Text="Submit" />
                </td>
                <td>&nbsp;</td>
                <td class="auto-style4">&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
        </table>
    </form>
</body>
</html>
