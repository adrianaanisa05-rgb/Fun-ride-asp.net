<%@ Page Title="Promotions" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Promotions.aspx.cs" Inherits="FunRide.Promotions" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
    .btn-clear {
        margin-bottom: 0px;
    }
</style>
</asp:Content>

<asp:Content ID="Content5" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h1>Family Rides</h1>
    <asp:CheckBoxList ID="chkAdultRM50" runat="server" OnSelectedIndexChanged="CheckBoxList1_SelectedIndexChanged" AutoPostBack="true">
        <asp:ListItem Text="All-Access Pass Adult" Value="70" />
        <asp:ListItem Text="All-Access Pass Kid" Value="35" />
        <asp:ListItem Text="Limited Ride Pass Adult (5 Rides)" Value="50" />
        <asp:ListItem Text="Limited Ride Pass Kid (5 Rides)" Value="25" />
        <asp:ListItem Text="Single Ride Pass Adult" Value="15" />
        <asp:ListItem Text="Single Ride Pass Kid" Value="10" />
    </asp:CheckBoxList>

    <h1>Kiddie Rides</h1>
    <asp:CheckBoxList ID="CheckBoxList1" runat="server" AutoPostBack="true">
        <asp:ListItem Text="All Rides" Value="30" />
        <asp:ListItem Text="Choose only one type of ride" Value="10" />
    </asp:CheckBoxList>

    <h1>Adults Only Rides</h1>
    <asp:CheckBoxList ID="CheckBoxList2" runat="server" AutoPostBack="true">
        <asp:ListItem Text="All Rides" Value="45" />
        <asp:ListItem Text="Choose only one type of ride" Value="15" />
    </asp:CheckBoxList>

    <h2>Enter Number of Visitors</h2>
    Adults: <asp:TextBox ID="txtAdults" runat="server"></asp:TextBox><br />
    Children: <asp:TextBox ID="txtChildren" runat="server"></asp:TextBox><br />
    Seniors: <asp:TextBox ID="txtSeniors" runat="server"></asp:TextBox><br />
    Children (<4 years old): <asp:TextBox ID="txtChildrenUnder4" runat="server"></asp:TextBox><br />
    Membership: <asp:CheckBox ID="chkMembership" runat="server" /><br />
    <asp:Button ID="Calculate" runat="server" Text="Calculate" OnClick="Calculate_Click" Width="182px" />
    <asp:TextBox ID="TextBox2" runat="server" ReadOnly="true" Width="633px"></asp:TextBox>

    <br />n sscv
<br />

    <asp:Button ID="ClearButton" runat="server" Text="Clear" OnClick="Clear_Click" CssClass="btn-clear" Width="169px" />

    <h2 style="color: #ff00c1; font-family: 'Arial', sans-serif; text-align: center;">
     𝕋𝕙𝕒𝕟𝕜 𝕪𝕠𝕦 𝕗𝕠𝕣 𝕓𝕠𝕠𝕜𝕚𝕟𝕘 𝕨𝕚𝕥𝕙 𝕦𝕤. 𝔼𝕟𝕛𝕠𝕪 𝕪𝕠𝕦𝕣 𝕧𝕖𝕣𝕪 𝕗𝕦𝕟 𝕣𝕚𝕕𝕖! ♡
    </h2>

    </asp:Content>
