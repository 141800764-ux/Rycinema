<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="Delete.aspx.cs" Inherits="RyCinema.Delete" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table style="width:100%;">
        <tr>
            <td colspan="3">&nbsp;</td>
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
            <td>
                <asp:Label ID="lbldelete" runat="server" Text="Delete Movie" BackColor="#9999FF" BorderColor="#666699" ForeColor="#003366"></asp:Label>
                <br />
                <br />
                <asp:TextBox ID="txtdelete" runat="server"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:Button ID="Btndelete" runat="server" OnClick="Btndelete_Click" Text="Click here to Delete" />
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="lbldeleterecord" runat="server" Text="Are you sure you want to Delete this Record?" Visible="False" BackColor="#666699"></asp:Label>
                <br />
                <asp:Label ID="lblRecCancelled" runat="server" Text="This action has been cancelled!" Visible="False" BackColor="#666699"></asp:Label>
                <br />
                <asp:Button ID="BtnConfirm" runat="server" OnClick="BtnConfirm_Click" Text="Confirm" />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:Button ID="BtnCancel" runat="server" OnClick="BtnCancel_Click" Text="Cancel" />
                <br />
                <br />
                <asp:Label ID="lblyourRECdeleted" runat="server" Text="Your record has been deleted!" Visible="False" BackColor="#666699" BorderColor="#666699" ForeColor="#000066"></asp:Label>
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td colspan="3">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="Id" DataSourceID="SqlDataSource1" Visible="False">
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
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:MoviesConnectionString4 %>" DeleteCommand="DELETE FROM Movies WHERE (MovieCode = @MovieCode)" InsertCommand="INSERT INTO [Movies] ([Id], [Titles], [Disciption], [MoviePrice], [Age], [Staring], [Genre], [MovieCode], [ReleaseDate], [Duration], [DirectedBy], [MovieImage]) VALUES (@Id, @Titles, @Disciption, @MoviePrice, @Age, @Staring, @Genre, @MovieCode, @ReleaseDate, @Duration, @DirectedBy, @MovieImage)" SelectCommand="SELECT * FROM [Movies] WHERE ([MovieCode] = @MovieCode)" UpdateCommand="UPDATE [Movies] SET [Titles] = @Titles, [Disciption] = @Disciption, [MoviePrice] = @MoviePrice, [Age] = @Age, [Staring] = @Staring, [Genre] = @Genre, [MovieCode] = @MovieCode, [ReleaseDate] = @ReleaseDate, [Duration] = @Duration, [DirectedBy] = @DirectedBy, [MovieImage] = @MovieImage WHERE [Id] = @Id">
                    <DeleteParameters>
                        <asp:controlParameter ControlID="txtdelete" Name="MovieCode" />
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
                    <SelectParameters>
                        <asp:ControlParameter ControlID="txtdelete" Name="MovieCode" PropertyName="Text" Type="String" />
                    </SelectParameters>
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
            </td>
        </tr>
    </table>
</asp:Content>
