<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="VideocardsMartin.Contact" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <main aria-labelledby="title">
        <h1 id="title"><%: Title %>Lisa uus kategooria</h1>
<p>
    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CellPadding="4" DataKeyNames="videokaardkategooriaId" DataSourceID="SqlDataSource1kat" ForeColor="#333333" GridLines="None">
        <AlternatingRowStyle BackColor="White" />
        <Columns>
            <asp:CommandField DeleteText="Kustuta" ShowDeleteButton="True" />
            <asp:BoundField DataField="videokaardkategooriaId" HeaderText="videokaardkategooriaId" InsertVisible="False" ReadOnly="True" SortExpression="videokaardkategooriaId" Visible="False" />
            <asp:BoundField DataField="videokaardkategooria" HeaderText="videokaardkategooria" SortExpression="videokaardkategooria" />
            <asp:BoundField DataField="kirjeldus" HeaderText="kirjeldus" SortExpression="kirjeldus" />
        </Columns>
        <EditRowStyle BackColor="#7C6F57" />
        <FooterStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
        <HeaderStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
        <PagerStyle BackColor="#666666" ForeColor="White" HorizontalAlign="Center" />
        <RowStyle BackColor="#E3EAEB" />
        <SelectedRowStyle BackColor="#C5BBAF" Font-Bold="True" ForeColor="#333333" />
        <SortedAscendingCellStyle BackColor="#F8FAFA" />
        <SortedAscendingHeaderStyle BackColor="#246B61" />
        <SortedDescendingCellStyle BackColor="#D4DFE1" />
        <SortedDescendingHeaderStyle BackColor="#15524A" />
    </asp:GridView>
    <asp:SqlDataSource ID="SqlDataSource1kat" runat="server" ConnectionString="<%$ ConnectionStrings:videocardsMartinConnectionString1 %>" DeleteCommand="DELETE FROM [videokaardkategooria] WHERE [videokaardkategooriaId] = @videokaardkategooriaId" InsertCommand="INSERT INTO [videokaardkategooria] ([videokaardkategooria], [kirjeldus]) VALUES (@videokaardkategooria, @kirjeldus)" SelectCommand="SELECT * FROM [videokaardkategooria]" UpdateCommand="UPDATE [videokaardkategooria] SET [videokaardkategooria] = @videokaardkategooria, [kirjeldus] = @kirjeldus WHERE [videokaardkategooriaId] = @videokaardkategooriaId">
        <DeleteParameters>
            <asp:Parameter Name="videokaardkategooriaId" Type="Int32" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="videokaardkategooria" Type="String" />
            <asp:Parameter Name="kirjeldus" Type="String" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="videokaardkategooria" Type="String" />
            <asp:Parameter Name="kirjeldus" Type="String" />
            <asp:Parameter Name="videokaardkategooriaId" Type="Int32" />
        </UpdateParameters>
    </asp:SqlDataSource>
</p>
<p>
    <asp:DetailsView ID="DetailsView1" runat="server" AutoGenerateRows="False" CellPadding="4" DataKeyNames="videokaardkategooriaId" DataSourceID="SqlDataSource1kat" DefaultMode="Insert" ForeColor="#333333" GridLines="None" Height="50px" Width="125px">
        <AlternatingRowStyle BackColor="White" />
        <CommandRowStyle BackColor="#C5BBAF" Font-Bold="True" />
        <EditRowStyle BackColor="#7C6F57" />
        <FieldHeaderStyle BackColor="#D0D0D0" Font-Bold="True" />
        <Fields>
            <asp:BoundField DataField="videokaardkategooriaId" HeaderText="videokaardkategooriaId" InsertVisible="False" ReadOnly="True" SortExpression="videokaardkategooriaId" />
            <asp:BoundField DataField="videokaardkategooria" HeaderText="videokaardkategooria" SortExpression="videokaardkategooria" />
            <asp:BoundField DataField="kirjeldus" HeaderText="kirjeldus" SortExpression="kirjeldus" />
            <asp:CommandField CancelText="Loobu" InsertText="Lisa" ShowInsertButton="True" />
        </Fields>
        <FooterStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
        <HeaderStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
        <PagerStyle BackColor="#666666" ForeColor="White" HorizontalAlign="Center" />
        <RowStyle BackColor="#E3EAEB" />
    </asp:DetailsView>
</p>
    </main>
</asp:Content>
