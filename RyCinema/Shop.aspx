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
                <asp:ImageButton ID="ImageButton1" runat="server" Height="200px" ImageUrl='<%# Eval("MovieImage") %>' Width="200px" />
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
                <br />
                <br />
            </ItemTemplate>
        </asp:DataList>
    </div>

    <asp:SqlDataSource ID="SqlDataSource2" runat="server" 
        ConnectionString="<%$ ConnectionStrings:MoviesConnectionString3 %>" 
        SelectCommand="SELECT [Id], [Titles], [Disciption], [MoviePrice], [Age], [Staring], [Genre], [MovieCode], [ReleaseDate], [Duration], [DirectedBy], [MovieImage] FROM [Movies] WHERE ([MovieCode] = @MovieCode)">
        <SelectParameters>
            <asp:SessionParameter Name="MovieCode" SessionField="Titles" Type="String" />
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="Id" DataSourceID="SqlDataSource1" EmptyDataText="There are no data records to display." Visible="False">
        <Columns>
            <asp:BoundField DataField="Id" HeaderText="Id" ReadOnly="True" SortExpression="Id" />
            <asp:BoundField DataField="Titles" HeaderText="Titles" SortExpression="Titles" />
            <asp:BoundField DataField="Disciption" HeaderText="Disciption" SortExpression="Disciption" />
            <asp:BoundField DataField="MoviePrice" HeaderText="MoviePrice" SortExpression="MoviePrice" />
            <asp:BoundField DataField="Age" HeaderText="Age" SortExpression="Age" />
            <asp:BoundField DataField="Staring" HeaderText="Staring" SortExpression="Staring" />
            <asp:BoundField DataField="Genre" HeaderText="Genre" SortExpression="Genre" />
            <asp:BoundField DataField="MovieCode" HeaderText="MovieCode" SortExpression="MovieCode" />
            <asp:BoundField DataField="ReleaseDate" HeaderText="ReleaseDate" SortExpression="ReleaseDate" />
            <asp:BoundField DataField="Duration" HeaderText="Duration" SortExpression="Duration" />
            <asp:BoundField DataField="DirectedBy" HeaderText="DirectedBy" SortExpression="DirectedBy" />
            <asp:BoundField DataField="MovieImage" HeaderText="MovieImage" SortExpression="MovieImage" />
        </Columns>
    </asp:GridView>

    <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
        ConnectionString="<%$ ConnectionStrings:MoviesConnectionString4 %>" 
        DeleteCommand="DELETE FROM [Movies] WHERE [Id] = @Id" 
        InsertCommand="INSERT INTO [Movies] ([Id], [Titles], [Disciption], [MoviePrice], [Age], [Staring], [Genre], [MovieCode], [ReleaseDate], [Duration], [DirectedBy], [MovieImage]) VALUES (@Id, @Titles, @Disciption, @MoviePrice, @Age, @Staring, @Genre, @MovieCode, @ReleaseDate, @Duration, @DirectedBy, @MovieImage)" 
        SelectCommand="SELECT [Id], [Titles], [Disciption], [MoviePrice], [Age], [Staring], [Genre], [MovieCode], [ReleaseDate], [Duration], [DirectedBy], [MovieImage] FROM [Movies]" 
        UpdateCommand="UPDATE [Movies] SET [Titles] = @Titles, [Disciption] = @Disciption, [MoviePrice] = @MoviePrice, [Age] = @Age, [Staring] = @Staring, [Genre] = @Genre, [MovieCode] = @MovieCode, [ReleaseDate] = @ReleaseDate, [Duration] = @Duration, [DirectedBy] = @DirectedBy, [MovieImage] = @MovieImage WHERE [Id] = @Id">
        <DeleteParameters>
            <asp:Parameter Name="Id" Type="Int32" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="Id" Type="Int32" />
            <asp:Parameter Name="Titles" Type="String" />
            <asp:Parameter Name="Disciption" Type="String" />
            <asp:Parameter Name="MoviePrice" Type="Decimal" />
            <asp:Parameter Name="Age" Type="String" />
            <asp:Parameter Name="Staring" Type="String" />
            <asp:Parameter Name="Genre" Type="String" />
            <asp:Parameter Name="MovieCode" Type="String" />
            <asp:Parameter Name="ReleaseDate" Type="String" />
            <asp:Parameter Name="Duration" Type="String" />
            <asp:Parameter Name="DirectedBy" Type="String" />
            <asp:Parameter Name="MovieImage" Type="String" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="Titles" Type="String" />
            <asp:Parameter Name="Disciption" Type="String" />
            <asp:Parameter Name="MoviePrice" Type="Decimal" />
            <asp:Parameter Name="Age" Type="String" />
            <asp:Parameter Name="Staring" Type="String" />
            <asp:Parameter Name="Genre" Type="String" />
            <asp:Parameter Name="MovieCode" Type="String" />
            <asp:Parameter Name="ReleaseDate" Type="String" />
            <asp:Parameter Name="Duration" Type="String" />
            <asp:Parameter Name="DirectedBy" Type="String" />
            <asp:Parameter Name="MovieImage" Type="String" />
            <asp:Parameter Name="Id" Type="Int32" />
        </UpdateParameters>
    </asp:SqlDataSource>
</asp:Content>