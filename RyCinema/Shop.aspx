<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Shop.aspx.cs" Inherits="RyCinema.Shop" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style6 {
            text-align: center;
            align-content: center;
            align-items: center;
            justify-items:center;
            display: flex;
            gap: -30px;
            flex-wrap: wrap;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h1>Choose Your Movie Here</h1>
    <h1>Watch what you want to watch!!</h1>
    
    <div class="auto-style6">
        <asp:DataList ID="DataList1" runat="server" DataSourceID="SqlDataSource1" RepeatDirection="Horizontal" RepeatColumns="4" DataKeyField="Id" HorizontalAlign="Center" OnItemCommand="DataList1_ItemCommand" Width="200px" BackColor="#99CCFF" BorderColor="#99CCFF">
            <ItemTemplate>
                <asp:ImageButton 
                    ID="ImageButton1" 
                    runat="server" 
                    Height="200px" Width="200px" 
                    ImageUrl='<%# Eval("MovieImage") %>' 
                    CommandName="SelectMovie" 
                    CommandArgument='<%# Eval("MovieCode") %>' />
                <br />
                Titles:
                <asp:Label ID="TitlesLabel" runat="server" Text='<%# Eval("Titles") %>' />
                <br />
                MoviePrice:
                <asp:Label ID="MoviePriceLabel" runat="server" Text='<%# Eval("MoviePrice") %>' />
                <br />
                MovieCode:
                <asp:Label ID="MovieCodeLabel" runat="server" Text='<%# Eval("MovieCode") %>' />
                <br />
                Age:
                <asp:Label ID="AgeLabel" runat="server" Text='<%# Eval("Age") %>' />
                <br />
                Genre:
                <asp:Label ID="GenreLabel" runat="server" Text='<%# Eval("Genre") %>' />
                <br />
                ReleaseDate:
                <asp:Label ID="ReleaseDateLabel" runat="server" Text='<%# Eval("ReleaseDate") %>' />
                <br />
                Duration:
                <asp:Label ID="DurationLabel" runat="server" Text='<%# Eval("Duration") %>' />
                <br /><br />
            </ItemTemplate>
        </asp:DataList>
    </div>

    <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
        ConnectionString="<%$ ConnectionStrings:MoviesConnectionString4 %>" 
        SelectCommand="SELECT [Id], [Titles], [Disciption], [MoviePrice], [Age], [Staring], [Genre], [MovieCode], [ReleaseDate], [Duration], [DirectedBy], [MovieImage] FROM [Movies]">
    </asp:SqlDataSource>
</asp:Content>
