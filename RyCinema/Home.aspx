   <%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="RyCinema.Home" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        * {box-sizing: border-box;}
body {font-family: Verdana, sans-serif;}
.mySlides {display: none;}
img {vertical-align: middle;}

/* Slideshow container */
.slideshow-container {
  max-width: 1000px;
  position: relative;
  margin: auto;
}

/* Caption text */
.text {
  color: #f2f2f2;
  font-size: 15px;
  padding: 8px 12px;
  position: absolute;
  bottom: 8px;
  width: 100%;
  text-align: center;
}

/* Number text (1/3 etc) */
.numbertext {
  color: #f2f2f2;
  font-size: 12px;
  padding: 8px 12px;
  position: absolute;
  top: 0;
}

/* The dots/bullets/indicators */
.dot {
  height: 15px;
  width: 15px;
  margin: 0 2px;
  background-color: #bbb;
  border-radius: 50%;
  display: inline-block;
  transition: background-color 0.6s ease;
}

.active {
  background-color: #717171;
}

/* Fading animation */
.fade {
  animation-name: fade;
  animation-duration: 1.5s;
}

@keyframes fade {
  from {opacity: .4} 
  to {opacity: 1}
}

/* On smaller screens, decrease text size */
@media only screen and (max-width: 300px) {
  .text {font-size: 11px}
}
</style>
</head>
<body>

<div class="slideshow-container" style="position:relative;left:-24%;">

<div class="mySlides fade">
  <div class="numbertext">1 / 3</div>
  <img src="images/slideShowImage.jpg" style="">
  <div class="text">Caption Text</div>
</div>

<div class="mySlides fade">
  <div class="numbertext">2 / 3</div>
  <img src="images/slideShowImage1.jpg" style="">
  <div class="text">Caption Two</div>
</div>

<div class="mySlides fade">
  <div class="numbertext">3 / 3</div>
  <img src="images/slideShowImage2.jpg" style="">
  <div class="text">Caption Three</div>
</div>

</div>
<br>

<div style="text-align:center">
  <span class="dot"></span> 
  <span class="dot"></span> 
  <span class="dot"></span> 
</div>
    
    
</style>
    <script>
        let slideIndex = 0;
        showSlides();

        function showSlides() {
            let i;
            let slides = document.getElementsByClassName("mySlides");
            let dots = document.getElementsByClassName("dot");
            for (i = 0; i < slides.length; i++) {
                slides[i].style.display = "none";
            }
            slideIndex++;
            if (slideIndex > slides.length) { slideIndex = 1 }
            for (i = 0; i < dots.length; i++) {
                dots[i].className = dots[i].className.replace(" active", "");
            }
            slides[slideIndex - 1].style.display = "block";
            dots[slideIndex - 1].className += " active";
            setTimeout(showSlides, 4000); // Change image every 4 seconds
        }
    </script>
    <style type="text/css">
        .auto-style6 {
            height: 194px;
        }
    </style>
   </asp:Content>

    

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="height: 1691px">
    <br />
    <br />
    <br />
    <br />
    <br />
    <br />
    <table style="width: 98%;">
        <tr>
            <td class="auto-style1">
                <asp:TextBox ID="txtsearch" runat="server"></asp:TextBox>
&nbsp;&nbsp;
                <asp:Button ID="Btnsearch" runat="server" BackColor="#00FF99" BorderColor="#0066FF" BorderStyle="Outset" Text="Search" OnClick="Btnsearch_Click1" Width="115px" />
            </td>
            <td class="auto-style2">
                &nbsp;</td>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style1">
                <asp:DataList ID="DataList1" runat="server" DataKeyField="Id" RepeatDirection="Horizontal" RepeatColumns="5" DataSourceID="SqlDataSource1">
                    <ItemTemplate>
                        <asp:ImageButton ID="ImageButton5" runat="server" Height="200px" ImageUrl='<%# Eval("MovieImage") %>' Width="200px" />
                        <br />
                        <br />
                        Id:
                        <asp:Label ID="IdLabel" runat="server" Text='<%# Eval("Id") %>' />
                        <br />
                        Titles:
                        <asp:Label ID="TitlesLabel" runat="server" Text='<%# Eval("Titles") %>' />
                        <br />
                        MoviePrice:
                        <asp:Label ID="MoviePriceLabel" runat="server" Text='<%# Eval("MoviePrice") %>' />
                        <br />
                        Disciption:
                        <asp:Label ID="DisciptionLabel" runat="server" Text='<%# Eval("Disciption") %>' />
                        <br />
                        Age:
                        <asp:Label ID="AgeLabel" runat="server" Text='<%# Eval("Age") %>' />
                        <br />
                        Staring:
                        <asp:Label ID="StaringLabel" runat="server" Text='<%# Eval("Staring") %>' />
                        <br />
                        Genre:
                        <asp:Label ID="GenreLabel" runat="server" Text='<%# Eval("Genre") %>' />
                        <br />
                        MovieCode:
                        <asp:Label ID="MovieCodeLabel" runat="server" Text='<%# Eval("MovieCode") %>' />
                        <br />
                        ReleaseDate:
                        <asp:Label ID="ReleaseDateLabel" runat="server" Text='<%# Eval("ReleaseDate") %>' />
                        <br />
                        Duration:
                        <asp:Label ID="DurationLabel" runat="server" Text='<%# Eval("Duration") %>' />
                        <br />
                        DirectedBy:
                        <asp:Label ID="DirectedByLabel" runat="server" Text='<%# Eval("DirectedBy") %>' />
                        <br />
                        MovieImage:
                        <asp:Label ID="MovieImageLabel" runat="server" Text='<%# Eval("MovieImage") %>' />
                        <br />
<br />
                    </ItemTemplate>
                </asp:DataList>
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:MoviesConnectionString5 %>" SelectCommand="SELECT [Id], [Titles], [MoviePrice], [Disciption], [Age], [Staring], [Genre], [MovieCode], [ReleaseDate], [Duration], [DirectedBy], [MovieImage] FROM [Movies] WHERE ([Titles] LIKE '%' + @Titles + '%')">
                    <SelectParameters>
                        <asp:SessionParameter Name="Titles" SessionField="search" Type="String" />
                    </SelectParameters>
                </asp:SqlDataSource>
                <br />
                <br />
                <br />
                <br />
                <br />
                <asp:ImageButton ID="ImageButton1" runat="server" Height="200px" ImageUrl="~/images/lilo&amp;StitchMovie.jpg" PostBackUrl="~/Shop.aspx" Width="200px" />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:ImageButton ID="ImageButton2" runat="server" Height="200px" ImageUrl="~/images/F1Movie.jpg" PostBackUrl="~/Shop.aspx" Width="200px" />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:ImageButton ID="ImageButton3" runat="server" Height="200px" ImageUrl="~/images/FourLettersofLoveMovie.jpg" PostBackUrl="~/Shop.aspx" Width="200px" />
            </td>
        </tr>
        <tr>
            <td class="auto-style1">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:ImageButton ID="ImageButton4" runat="server" Height="200px" ImageUrl="~/images/ChooseMovie.jpg" PostBackUrl="~/Shop.aspx" Width="200px" />
            </td>
        </tr>
        <tr>
            <td class="auto-style6">
                &nbsp;</td>
            <td class="auto-style6"></td>
            <td class="auto-style6">
                <asp:Button ID="Button2" runat="server" BackColor="#FFCC99" BorderColor="#0033CC" BorderStyle="Solid" Height="152px" OnClick="Button2_Click" Text="For Admin Use Only!" Width="176px" />
            </td>
        </tr>
    </table>
    <br />
    <br />
    <br />
    <br />
    <br />
    <br />
    <table style="width: 100%;">
        <tr>
            <td class="auto-style4">
                <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Write a Review on our page here!" Width="274px" />
            </td>
            <td class="auto-style5">
                &nbsp;</td>
            <td class="auto-style5">
                &nbsp;</td>
        </tr>
    </table>
</div>
</asp:Content>
