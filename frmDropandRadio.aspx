<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="frmDropandRadio.aspx.cs" Inherits="MyWebApp1.frmDropandRadio" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 50%;
        }
        .auto-style2 {
            text-align: center;
        }
        .auto-style3 {
            color: #FF0000;
            font-size: x-large;
            background-color: #FFFFFF;
        }
        .auto-style4 {
            height: 26px;
        }
        .auto-style5 {
            background-color: #FF0000;
        }
        .auto-style6 {
            height: 26px;
            text-align: center;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
        &nbsp;<table class="auto-style1">
                <tr>
                    <td class="auto-style2" colspan="2"><strong><span class="auto-style3">Questions</span></strong></td>
                    <td class="auto-style2">&nbsp;</td>
                </tr>
                <tr>
                    <td colspan="2"><strong>1.Which of the following are continents?</strong></td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td>
                        <asp:CheckBox ID="chkAfrica" runat="server" Text="Africa" />
                    </td>
                    <td>
                        <asp:CheckBox ID="chkAustralia" runat="server" Text="Australia" />
                    </td>
                    <td>
                        &nbsp;</td>
                </tr>
                <tr>
                    <td>
                        <asp:CheckBox ID="chkGreenland" runat="server" Text="Greenland" />
                    </td>
                    <td>
                        <asp:CheckBox ID="chkAsia" runat="server" Text="Asia" />
                    </td>
                    <td>
                        <asp:Label ID="lblContinents" runat="server"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td colspan="2">
                        <h4>2.Which of the following are prime numbers?</h4>
                    </td>
                    <td>
                        &nbsp;</td>
                </tr>
                <tr>
                    <td>
                        <asp:CheckBox ID="chk2" runat="server" Text="2" />
                    </td>
                    <td>
                        <asp:CheckBox ID="chk4" runat="server" Text="4" />
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style4">
                        <asp:CheckBox ID="chk5" runat="server" Text="5" />
                    </td>
                    <td class="auto-style4">
                        <asp:CheckBox ID="chk9" runat="server" Text="9" />
                    </td>
                    <td class="auto-style4">
                        <asp:Label ID="lblPrime" runat="server"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td colspan="2">
                        <h4>3. Which of the following are programming languages?</h4>
                    </td>
                    <td>
                        &nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style4">
                        <asp:CheckBox ID="chkPython" runat="server" Text="Python" />
                    </td>
                    <td class="auto-style4">
                        <asp:CheckBox ID="chkHtml" runat="server" Text="HTML" />
                    </td>
                    <td class="auto-style4">
                        &nbsp;</td>
                </tr>
                <tr>
                    <td>
                        <asp:CheckBox ID="chkJava" runat="server" Text="Java" />
                    </td>
                    <td>
                        <asp:CheckBox ID="chkSQL" runat="server" Text="SQL" />
                    </td>
                    <td>
                        <asp:Label ID="lbllanguages" runat="server"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td>
                        &nbsp;</td>
                    <td>
                        &nbsp;</td>
                    <td>
                        &nbsp;</td>
                </tr>
                <tr>
                    <td colspan="2">
                        <h4>4. Which of the following are parts of the human digestive system?</h4>
                    </td>
                    <td>
                        &nbsp;</td>
                </tr>
                <tr>
                    <td>
                        <asp:CheckBox ID="chkStomach" runat="server" Text="Stomach" />
                    </td>
                    <td>
                        <asp:CheckBox ID="chkLungs" runat="server" Text="Lungs" />
                    </td>
                    <td>
                        &nbsp;</td>
                </tr>
                <tr>
                    <td>
                        <asp:CheckBox ID="chkBrain" runat="server" Text="Brain" />
                    </td>
                    <td>
                        <asp:CheckBox ID="chkliver" runat="server" Text="Liver" />
                    </td>
                    <td>
                        <asp:Label ID="lblSystem" runat="server"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td colspan="2">
                        <h4>5. Which of the following are considered basic shapes in geometry?</h4>
                    </td>
                    <td>
                        &nbsp;</td>
                </tr>
                <tr>
                    <td>
                        <asp:CheckBox ID="chkCircle" runat="server" Text="Circle" />
                    </td>
                    <td>
                        <asp:CheckBox ID="chkTriangle" runat="server" Text="Triangle" />
                    </td>
                    <td>
                        &nbsp;</td>
                </tr>
                <tr>
                    <td>
                        <asp:CheckBox ID="chkCube" runat="server" Text="Cube" />
                    </td>
                    <td>
                        <asp:CheckBox ID="chkRectangle" runat="server" Text="Rectangle" />
                    </td>
                    <td>
                        <asp:Label ID="lblGeometry" runat="server"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style4" colspan="2">
                        <h4>6.Which is the largest planet in our solar system?</h4>
                    </td>
                    <td class="auto-style4">&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style4">
                        <asp:RadioButton ID="rbEarth" runat="server" GroupName="6" Text="Earth" />
                    </td>
                    <td class="auto-style4">
                        <asp:RadioButton ID="rbMars" runat="server" GroupName="6" Text="Mars" />
                    </td>
                    <td class="auto-style4">&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style4">
                        <asp:RadioButton ID="rbJupiter" runat="server" GroupName="6" Text="Jupiter" />
                    </td>
                    <td class="auto-style4">
                        <asp:RadioButton ID="rbSaturn" runat="server" GroupName="6" Text="Saturn" />
                    </td>
                    <td class="auto-style4">
                        <asp:Label ID="lblSolar" runat="server"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style4">&nbsp;</td>
                    <td class="auto-style4">&nbsp;</td>
                    <td class="auto-style4">&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style4" colspan="2">
                        <h4>7.What is the capital of France?</h4>
                    </td>
                    <td class="auto-style4">&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style4">
                        <asp:RadioButton ID="rbBerlin" runat="server" GroupName="7" Text="Berlin" />
                    </td>
                    <td class="auto-style4">
                        <asp:RadioButton ID="rbMadrid" runat="server" GroupName="7" Text="Madrid" />
                    </td>
                    <td class="auto-style4">&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style4">
                        <asp:RadioButton ID="rbParis" runat="server" GroupName="7" Text="Paris" />
                    </td>
                    <td class="auto-style4">
                        <asp:RadioButton ID="rbRome" runat="server" GroupName="7" Text="Rome" />
                    </td>
                    <td class="auto-style4">
                        <asp:Label ID="lblCapital" runat="server"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style4">&nbsp;</td>
                    <td class="auto-style4">&nbsp;</td>
                    <td class="auto-style4">&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style4" colspan="2">
                        <h4>8.What is the chemical symbol for water?</h4>
                    </td>
                    <td class="auto-style4">&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style4">
                        <asp:RadioButton ID="rbCO2" runat="server" GroupName="8" Text="CO2" />
                    </td>
                    <td class="auto-style4">
                        <asp:RadioButton ID="rbH2O" runat="server" GroupName="8" Text="H20" />
                    </td>
                    <td class="auto-style4">&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style4">
                        <asp:RadioButton ID="rbO2" runat="server" GroupName="8" Text="O2" />
                    </td>
                    <td class="auto-style4">
                        <asp:RadioButton ID="rbH2" runat="server" GroupName="8" Text="H2" />
                    </td>
                    <td class="auto-style4">
                        <asp:Label ID="lblWater" runat="server"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style4">&nbsp;</td>
                    <td class="auto-style4">&nbsp;</td>
                    <td class="auto-style4">&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style4" colspan="2">
                        <h4>9.What is the largest ocean on Earth?</h4>
                    </td>
                    <td class="auto-style4">&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style4" colspan="2">
                        <asp:DropDownList ID="ddlOcean" runat="server" OnSelectedIndexChanged="ddlOcean_SelectedIndexChanged">
                            <asp:ListItem>-Select-</asp:ListItem>
                            <asp:ListItem>Pacific Ocean</asp:ListItem>
                            <asp:ListItem>Atlantic Ocean</asp:ListItem>
                            <asp:ListItem>Southern Ocean</asp:ListItem>
                            <asp:ListItem>Indian Ocean</asp:ListItem>
                        </asp:DropDownList>
                    </td>
                    <td class="auto-style4">
                        <asp:Label ID="lblmsgOcean" runat="server"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style4">&nbsp;</td>
                    <td class="auto-style4">&nbsp;</td>
                    <td class="auto-style4">&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style4">&nbsp;</td>
                    <td class="auto-style4">&nbsp;</td>
                    <td class="auto-style4">&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style4" colspan="2">
                        <h4>10.What is the sum of 15 and 28?</h4>
                    </td>
                    <td class="auto-style4">&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style4" colspan="2">
                        <asp:DropDownList ID="ddlSum" runat="server" OnSelectedIndexChanged="ddlSum_SelectedIndexChanged">
                            <asp:ListItem>-Select-</asp:ListItem>
                            <asp:ListItem>45</asp:ListItem>
                            <asp:ListItem>53</asp:ListItem>
                            <asp:ListItem>38</asp:ListItem>
                            <asp:ListItem>43</asp:ListItem>
                        </asp:DropDownList>
                    </td>
                    <td class="auto-style4">
                        <asp:Label ID="lblmsgSum" runat="server"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style4" colspan="2">&nbsp;</td>
                    <td class="auto-style4">&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style4" colspan="2">&nbsp;</td>
                    <td class="auto-style4">&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style6" colspan="2">Total marks:<asp:Label ID="lbltotal" runat="server"></asp:Label>
                    </td>
                    <td></td>
                    <td class="auto-style4"></td>
                </tr>
                <tr>
                    <td class="auto-style6" colspan="2">
                        <asp:Button ID="btnSubmit" runat="server" CssClass="auto-style5" OnClick="btnSubmit_Click" Text="Submit" />
                    </td>
                    <td class="auto-style6">&nbsp;</td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
