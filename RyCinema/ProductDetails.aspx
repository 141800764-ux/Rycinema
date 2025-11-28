<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="ProductDetails.aspx.cs" Inherits="RyCinema.ProductDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server"></asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container my-5">
        <div class="row">

            <!-- Movie Image -->
            <div class="col-md-4">
                <asp:Image ID="imgMovie" runat="server" CssClass="img-fluid rounded shadow" />
            </div>

            <!-- Movie Info & Add to Cart -->
            <div class="col-md-8 text-white">
                <h2><asp:Label ID="lblTitle" runat="server"></asp:Label></h2>
                <p><asp:Label ID="lblDescription" runat="server"></asp:Label></p>
                <p><strong>Price:</strong> R<asp:Label ID="lblPrice" runat="server"></asp:Label></p>

                <asp:Button ID="btnAddToCart" runat="server" Text="Add To Cart"
                    CssClass="btn btn-warning mt-3"
                    OnClick="btnAddToCart_Click" />

                <hr />

                <!-- Cart GridView -->
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
                    DataKeyNames="MovieCode" DataSourceID="SqlDataSource1" 
                    EmptyDataText="There are no data records to display.">
                    <Columns>
                        <asp:BoundField DataField="MovieCode" HeaderText="MovieCode" ReadOnly="True" />
                        <asp:BoundField DataField="Titles" HeaderText="Titles" />
                        <asp:BoundField DataField="MoviePrice" HeaderText="MoviePrice" />
                        <asp:BoundField DataField="Quantity" HeaderText="Quantity" />
                        <asp:BoundField DataField="Subtotal" HeaderText="Subtotal" />
                    </Columns>
                </asp:GridView>

                <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                    ConnectionString="<%$ ConnectionStrings:MoviesConnectionString5 %>" 
                    SelectCommand="SELECT [MovieCode], [Titles], [MoviePrice], [Quantity], [Subtotal] FROM [Cart]"
                    InsertCommand="INSERT INTO [Cart] ([MovieCode], [Titles], [MoviePrice], [Quantity], [Subtotal]) VALUES (@MovieCode, @Titles, @MoviePrice, @Quantity, @Subtotal)"
                    UpdateCommand="UPDATE [Cart] SET [Titles]=@Titles, [MoviePrice]=@MoviePrice, [Quantity]=@Quantity, [Subtotal]=@Subtotal WHERE [MovieCode]=@MovieCode"
                    DeleteCommand="DELETE FROM [Cart] WHERE [MovieCode]=@MovieCode">
                    
                    <InsertParameters>
                        <asp:Parameter Name="MovieCode" Type="Int32" />
                        <asp:Parameter Name="Titles" Type="String" />
                        <asp:Parameter Name="MoviePrice" Type="Decimal" />
                        <asp:Parameter Name="Quantity" Type="Int32" />
                        <asp:Parameter Name="Subtotal" Type="Decimal" />
                    </InsertParameters>

                    <UpdateParameters>
                        <asp:Parameter Name="Titles" Type="String" />
                        <asp:Parameter Name="MoviePrice" Type="Decimal" />
                        <asp:Parameter Name="Quantity" Type="Int32" />
                        <asp:Parameter Name="Subtotal" Type="Decimal" />
                        <asp:Parameter Name="MovieCode" Type="Int32" />
                    </UpdateParameters>

                    <DeleteParameters>
                        <asp:Parameter Name="MovieCode" Type="Int32" />
                    </DeleteParameters>
                </asp:SqlDataSource>

            </div>
        </div>
    </div>
</asp:Content>
