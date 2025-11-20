<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="NewUser.aspx.cs" Inherits="RyCinema.NewUser" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table style="width: 1328%; height: 493px; margin-top: 132px;">
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>
                <asp:Label ID="lblId" runat="server" Text="Id"></asp:Label>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:TextBox ID="txtid" runat="server"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>
                <asp:Label ID="lblTitle" runat="server" Text="Title"></asp:Label>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:TextBox ID="txtTitle" runat="server"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>
                <asp:Label ID="lblDiscription" runat="server" Text="Discription"></asp:Label>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:TextBox ID="txtDiscription" runat="server"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>
                <asp:Label ID="lblMovieprice" runat="server" Text="Movie Price"></asp:Label>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:TextBox ID="txtMovieprice" runat="server"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>
                <asp:Label ID="lblAge" runat="server" Text="Age"></asp:Label>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:TextBox ID="txtAge" runat="server"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>
                <asp:Label ID="lblStaring" runat="server" Text="Staring"></asp:Label>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:TextBox ID="txtStaring" runat="server"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>
                <asp:Label ID="lblGenre" runat="server" Text="Genre"></asp:Label>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:TextBox ID="txtGenre" runat="server"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>
                <asp:Label ID="lblMovieCode" runat="server" Text="Movie Code"></asp:Label>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:TextBox ID="txtMoviecode" runat="server"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>
                <asp:Label ID="lblReleasedate" runat="server" Text="Release date"></asp:Label>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:TextBox ID="txtReleasedate" runat="server"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>
                <asp:Label ID="lblDuration" runat="server" Text="Duration"></asp:Label>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:TextBox ID="txtDuration" runat="server"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>
                <asp:Label ID="lblDirectedby" runat="server" Text="Directed by"></asp:Label>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:TextBox ID="txtDirectedby" runat="server"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>
                <asp:Label ID="lblMovieimage" runat="server" Text="Movie Image"></asp:Label>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
                <asp:FileUpload ID="fu" runat="server" Width="286px" />
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:TextBox ID="txtimage" runat="server"></asp:TextBox>
                <br />
                <br />
                <asp:Button ID="BtnAddnew" runat="server" OnClick="BtnAddnew_Click" Text="Add Movie" BorderColor="#0099FF" BorderStyle="Solid" />
                <br />
                <asp:Label ID="lblSaved" runat="server" Text="Saved!" Visible="False"></asp:Label>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>
                &nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="Id" DataSourceID="SqlDataSource1" EmptyDataText="There are no data records to display." OnLoad="Page_Load">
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
                        <asp:BoundField DataField="DirectedBy" HeaderText="DirectedBy" SortExpression="Directedby" />
                        <asp:BoundField DataField="MovieImage" HeaderText="MovieImage" SortExpression="MovieImage" />
                    </Columns>
                </asp:GridView>
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:MoviesConnectionString2 %>" DeleteCommand="DELETE FROM [Movies] WHERE [Id] = @Id" InsertCommand="INSERT INTO [Movies] ([Id], [Titles], [Disciption], [MoviePrice], [Age], [Staring], [Genre], [MovieCode], [Releasedate], [Duration], [Directedby], [MovieImage]) VALUES (@Id, @Titles, @Disciption, @MoviePrice, @Age, @Staring, @Genre, @MovieCode, @ReleaseDate, @Duration, @Directedby, @MovieImage)" SelectCommand="SELECT Id, Titles, Disciption, [MoviePrice] AS MoviePrice, Age, Staring, Genre, [MovieCode] AS MovieCode, [Releasedate] AS Releasedate, Duration, [Directedby] AS Directedby, [MovieImage] AS MovieImage FROM Movies" UpdateCommand="UPDATE [Movies] SET [Titles] = @Titles, [Disciption] = @Disciption, [Movie Price] = @MoviePrice, [Age] = @Age, [Staring] = @Staring, [Genre] = @Genre, [Movie Code] = @MovieCode, [Release date] = @Releasedate, [Duration] = @Duration, [Directed by] = @Directedby, [Movie Image] = @MovieImage WHERE [Id] = @Id">
                    <DeleteParameters>
                        <asp:Parameter Name="Id" Type="Int32" />
                    </DeleteParameters>
                    <InsertParameters>
                        <asp:controlParameter ControlID ="txtid" Name="Id" Type="Int32" />
                        <asp:controlParameter ControlID ="txtTitle" Name="Titles" Type="String" />
                        <asp:controlParameter ControlID ="txtDiscription" Name="Disciption" Type="String" />
                        <asp:controlParameter ControlID ="txtMovieprice" Name="MoviePrice" Type="Decimal" />
                        <asp:controlParameter ControlID ="txtAge" Name="Age" Type="String" />
                        <asp:controlParameter ControlID ="txtStaring" Name="Staring" Type="String" />
                        <asp:controlParameter ControlID ="txtGenre" Name="Genre" Type="String" />
                        <asp:controlParameter ControlID ="txtMoviecode" Name="MovieCode" Type="String" />
                        <asp:controlParameter ControlID ="txtReleasedate" Name="ReleaseDate" Type="String" />
                        <asp:controlParameter ControlID ="txtDuration" Name="Duration" Type="String" />
                        <asp:controlParameter ControlID ="txtDirectedby" Name="DirectedBy" Type="String" />
                        <asp:controlParameter ControlID ="txtImage" Name="MovieImage" Type="String" />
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
                        <asp:Parameter Name="Directedby" Type="String" />
                        <asp:Parameter Name="MovieImage" Type="String" />
                        <asp:Parameter Name="Id" Type="Int32" />
                    </UpdateParameters>
                </asp:SqlDataSource>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td colspan="3">&nbsp;</td>
        </tr>
    </table>
</asp:Content>
