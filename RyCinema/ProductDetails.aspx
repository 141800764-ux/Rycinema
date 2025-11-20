<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="ProductDetails.aspx.cs" Inherits="RyCinema.ProductDetails" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:DataList ID="DataList1" runat="server" DataKeyField="Id" DataSourceID="SqlDataSource1">
    <ItemTemplate>
        <asp:ImageButton ID="ImageButton1" runat="server" ImageUrl='<%# Eval("MovieImage") %>' Height="200px" Width="200px" />
        <br />
        <br />
        Id:
        <asp:Label ID="IdLabel" runat="server" Text='<%# Eval("Id") %>' />
        <br />
        Titles:
        <asp:Label ID="TitlesLabel" runat="server" Text='<%# Eval("Titles") %>' />
        <br />
        Disciption:
        <asp:Label ID="DisciptionLabel" runat="server" Text='<%# Eval("Disciption") %>' />
        <br />
        MoviePrice:
        <asp:Label ID="MoviePriceLabel" runat="server" Text='<%# Eval("MoviePrice") %>' />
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
        MovieImage:
        <asp:Label ID="MovieImageLabel" runat="server" Text='<%# Eval("MovieImage") %>' />
        <br />
        DirectedBy:
        <asp:Label ID="DirectedByLabel" runat="server" Text='<%# Eval("DirectedBy") %>' />
        <br />
        Duration:
        <asp:Label ID="DurationLabel" runat="server" Text='<%# Eval("Duration") %>' />
        <br />
        ReleaseDate:
        <asp:Label ID="ReleaseDateLabel" runat="server" Text='<%# Eval("ReleaseDate") %>' />
        <br />
<br />
    </ItemTemplate>
</asp:DataList>
<asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:MoviesConnectionString4 %>" SelectCommand="SELECT [Id], [Titles], [Disciption], [MoviePrice], [Age], [Staring], [Genre], [MovieCode], [MovieImage], [DirectedBy], [Duration], [ReleaseDate] FROM [Movies] WHERE ([MovieCode] = @MovieCode)">
    <SelectParameters>
        <asp:SessionParameter Name="MovieCode" SessionField="MovieCode" Type="String" />
    </SelectParameters>
</asp:SqlDataSource>
<br />
<asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Book &amp; Pay Here!" />
</asp:Content>
