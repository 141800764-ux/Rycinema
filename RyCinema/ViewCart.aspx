<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="ViewCart.aspx.cs" Inherits="RyCinema.ViewCart" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h1>Your Shopping Cart</h1>
    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False">
        <Columns>
            <asp:BoundField DataField="Titles" HeaderText="Title" />
            <asp:BoundField DataField="MoviePrice" HeaderText="Price" DataFormatString="{0:C}" />
    <asp:TemplateField HeaderText="Remove">
    <ItemTemplate>
        <asp:Button ID="btnRemove" runat="server" Text="Remove" 
            CommandArgument='<%# Eval("MovieCode") %>' 
            OnClick="btnRemove_Click" />
    </ItemTemplate>
</asp:TemplateField>


        </Columns>
    </asp:GridView>
    <br />
    <asp:Button ID="btnCheckout" runat="server" Text="Proceed to Payment" OnClick="btnCheckout_Click" />
</asp:Content>
