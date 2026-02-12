<%@ Page Title="Booking" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Booking.aspx.cs" Inherits="FunRide.WebForm2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .clearButton {}
    </style>
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h2>Select Your Rides</h2>
    <h1>Family Rides</h1>
    <img src="Pics/FERRIS%20WHEEL.jpg"  width="200"/> <h2>𝙁𝙚𝙧𝙧𝙞𝙨 𝙒𝙝𝙚𝙚𝙡</h2> <h5 style="color:darkred">Scenid ride offering panoramic views. Thrill Level : 6/10 </h5> 
    <img src="Pics/Merry%20go%20round.jpg" width= "200"/><h2>𝙈𝙚𝙧𝙧𝙮-𝙜𝙤-𝙍𝙤𝙪𝙣𝙙</h2><h5 style="color:darkred">Classic carousel with colorful horses and music . Thrill Level : 3/10 </h5> 
    <img src="Pics/aqua%20splash.jpg"width ="200" /> <h2>𝘼𝙦𝙪𝙖 𝙎𝙥𝙡𝙖𝙨𝙝</h2><h5 style="color:darkred">Spiralling water slides for splashy fun .. Thrill Level : 5/10 </h5> 
    <asp:DropDownList ID="chkFamilyRides" runat="server">
         
        <asp:ListItem Text="All-Access Pass(Adult)RM 70" Value="70" />
        <asp:ListItem Text="All-Access Pass(Kid)RM 35" Value="35" />
         <asp:ListItem Text="Limited Ride Pass(5 Rides)Adult RM 50" Value="50" />
         <asp:ListItem Text="Limited Ride Pass(5 Rides)Kid RM 25" Value="25" />
         <asp:ListItem Text="Single Ride Pass(Adult) RM 15" Value="15" />
                 <asp:ListItem Text="Single Ride Pass(Kid) RM 10" Value="10" />
        </asp:DropDownList>
    <asp:TextBox ID="QuantityFamily" runat="server" Width="50" placeholder="Qty"></asp:TextBox>
    <asp:TextBox ID="TextBox1" runat="server" ReadOnly="true"></asp:TextBox>
    <asp:Button ID="Calculate" runat="server" Text="Calculate" OnClick="Calculate_Click" />

    <h1>Kiddie Rides</h1>
    <img src="Pics/mini%20roller.jpg" width="200" /><h2>𝙈𝙞𝙣𝙞 𝙍𝙤𝙡𝙡𝙚𝙧 𝘾𝙤𝙖𝙨𝙩𝙚𝙧</h2><h5 style="color:darkred">A fun roller coaster for kids. Thrill level : 6/10</h5>
    <img src="Pics/kiddle%20train.jpg" width="200"/><h2>𝙆𝙞𝙙𝙙𝙞𝙚 𝙏𝙧𝙖𝙞𝙣</h2><h5 style="color:darkred">A grace and playful train ride through the park. Thrill level : 4/10</h5>
    <img src="Pics/hot%20air%20balloon.jpg" width="200" /><h2>𝙎𝙖𝙢𝙗𝙖 𝘽𝙖𝙡𝙡𝙤𝙤𝙣</h2><h5 style="color:darkred">Colorful hot air balloon-themed gentle ride. Thrill level : 9/10</h5>
    <asp:DropDownList ID="chkKiddieRides" runat="server">
        <asp:ListItem Text="All Rides (RM 30)" Value="30" />
        <asp:ListItem Text="Choose only one type of ride (RM 10)" Value="10" />
    </asp:DropDownList>
    <asp:TextBox ID="QuantityKiddie" runat="server" Width ="70" placeholder="Qty" ></asp:TextBox>
    <asp:TextBox ID="TextBox2" runat="server" ReadOnly="true"></asp:TextBox>
    <asp:Button ID="Button2" runat="server" Text="Calculate" OnClick="Button2_Click"/>

    <h1>Adults-Only Rides</h1>
    <img src="Pics/sky%20diver.jpg" width="200" /><h2>𝙎𝙠𝙮 𝘿𝙞𝙫𝙚𝙧</h2><h5 style="color:darkred">A thrilling free-fall tower ride. Thrill level : 10/10</h5> 
    <img src="Pics/thunder%20wheel.png" width="200"/><h2>𝙏𝙝𝙪𝙣𝙙𝙚𝙧 𝙒𝙝𝙚𝙚𝙡</h2><h5 style="color:darkred">A giant Ferris wheel with dramatic lightning effects. Thrill level : 9/10</h5>
    <img src="Pics/twilight%20zone.png" width="200"/><h2>𝙏𝙬𝙞𝙡𝙞𝙜𝙝𝙩 𝙕𝙤𝙣𝙚</h2><h5 style="color:darkred">A spooky haunted house ride with a mysterious ambiance. Thrill level: 10/10</h5>
    <asp:DropDownList ID="chkAdultRides" runat="server">
        
        <asp:ListItem Text="All Rides (RM 45)" Value="45" />
        <asp:ListItem Text="Choose only one type of ride (RM 15)" Value="15" />
    </asp:DropDownList>
    <asp:TextBox ID="QuantityAdult" runat="server" Width="70" placeholder="Qty"></asp:TextBox>
    <asp:TextBox ID="TextBox3" runat="server" ReadOnly="false"></asp:TextBox>
<asp:Button ID="Button3" runat="server" Text="Calculate" OnClick="Button3_Click"/>
    <br />
    <br />
    <br />
<asp:Button ID="ClearButton" runat="server" Text="Clear" OnClick="Clear_Click" CssClass="clearButton" Width="146px" />

</asp:Content>


