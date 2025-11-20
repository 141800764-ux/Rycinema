<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="UpdateMovie.aspx.cs" Inherits="RyCinema.UpdateMovie" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style2 {
            height: 26px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table style="width:100%;">
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="lblId" runat="server" Text="Id"></asp:Label>
            </td>
            <td>
                <asp:TextBox ID="txtId" runat="server"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="lblTitles" runat="server" Text="Titles"></asp:Label>
            </td>
            <td>
                <asp:TextBox ID="txtTitles" runat="server"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="lblDiscription" runat="server" Text="Discription"></asp:Label>
            </td>
            <td>
                <asp:TextBox ID="txtDisciption" runat="server"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style2">
                <asp:Label ID="lblMoviePrice" runat="server" Text="Movie Price"></asp:Label>
            </td>
            <td class="auto-style2">
                <asp:TextBox ID="txtMoviePrice" runat="server"></asp:TextBox>
            </td>
            <td class="auto-style2"></td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="lblAge" runat="server" Text="Age"></asp:Label>
            </td>
            <td>
                <asp:TextBox ID="txtAge" runat="server"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="lblStaring" runat="server" Text="Staring"></asp:Label>
            </td>
            <td>
                <asp:TextBox ID="txtStaring" runat="server"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="lblGenre" runat="server" Text="Genre"></asp:Label>
            </td>
            <td>
                <asp:TextBox ID="txtGenre" runat="server"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="lblMovieCode" runat="server" Text="Movie Code"></asp:Label>
            </td>
            <td>
                <asp:TextBox ID="txtMovieCode" runat="server"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="lblReleaseDeate" runat="server" Text="Release Date"></asp:Label>
            </td>
            <td>
                <asp:TextBox ID="txtReleaseDate" runat="server"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="lblDuration" runat="server" Text="Duration"></asp:Label>
            </td>
            <td>
                <asp:TextBox ID="txtDuration" runat="server"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="lblDirectedBy" runat="server" Text="Directed By"></asp:Label>
            </td>
            <td>
                <asp:TextBox ID="txtDirectedBy" runat="server"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="lblMovieImage" runat="server" Text="Movie Image"></asp:Label>
            </td>
            <td>
                <asp:TextBox ID="txtMovieImage" runat="server"></asp:TextBox>
                <asp:FileUpload ID="txtFu" runat="server" />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:Button ID="Btnupdate" runat="server" OnClick="Btnupdate_Click" Text="UPDATE" />
                <asp:Label ID="lblupdate" runat="server" BackColor="#FFFFCC" Text="Your Movie Has been Updated successfully!" Visible="False"></asp:Label>
                <br />
                <br />
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td colspan="3">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="Id" DataSourceID="SqlDataSource1" EmptyDataText="There are no data records to display." OnRowDataBound="GridView1_RowDataBound" >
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
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:MoviesConnectionString4 %>" DeleteCommand="DELETE FROM [Movies] WHERE [Id] = @Id" InsertCommand="INSERT INTO [Movies] ([Id], [Titles], [Disciption], [MoviePrice], [Age], [Staring], [Genre], [MovieCode], [ReleaseDate], [Duration], [DirectedBy], [MovieImage]) VALUES (@Id, @Titles, @Disciption, @MoviePrice, @Age, @Staring, @Genre, @MovieCode, @ReleaseDate, @Duration, @DirectedBy, @MovieImage)" SelectCommand="SELECT [Id], [Titles], [Disciption], [MoviePrice], [Age], [Staring], [Genre], [MovieCode], [ReleaseDate], [Duration], [DirectedBy], [MovieImage] FROM [Movies]" UpdateCommand="UPDATE [Movies] SET [Titles] = @Titles, [Disciption] = @Disciption, [MoviePrice] = @MoviePrice, [Age] = @Age, [Staring] = @Staring, [Genre] = @Genre, [MovieCode] = @MovieCode, [ReleaseDate] = @ReleaseDate, [Duration] = @Duration, [DirectedBy] = @DirectedBy, [MovieImage] = @MovieImage WHERE [Id] = @Id">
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
                        <asp:controlParameter ControlID= "txtTitles" Name="Titles" Type="String" />
                        <asp:controlParameter ControlID= "txtDisciption" Name="Disciption" Type="String" />
                        <asp:controlParameter ControlID= "txtMoviePrice" Name="MoviePrice" Type="Decimal" />
                        <asp:controlParameter ControlID= "txtAge" Name="Age" Type="String" />
                        <asp:controlParameter ControlID= "txtStaring" Name="Staring" Type="String" />
                        <asp:controlParameter ControlID= "txtGenre" Name="Genre" Type="String" />
                        <asp:controlParameter ControlID= "txtMovieCode" Name="MovieCode" Type="String" />
                        <asp:controlParameter ControlID= "txtReleaseDate" Name="ReleaseDate" Type="String" />
                        <asp:controlParameter ControlID= "txtDuration" Name="Duration" Type="String" />
                        <asp:controlParameter ControlID= "txtDirectedBY" Name="DirectedBy" Type="String" />
                        <asp:Parameter Name="MovieImage" Type="String" />
                        <asp:controlParameter ControlID= "txtId" Name="Id" Type="Int32" />
                    </UpdateParameters>
                </asp:SqlDataSource>
            </td>
        </tr>
    </table>
</asp:Content>
