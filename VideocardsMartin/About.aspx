<%@ Page Title="Lisa uus videokaard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="VideocardsMartin.About" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <main aria-labelledby="title">
        <h1 id="title"><%: Title %></h1>
    <p>
        <asp:DetailsView ID="DetailsView1" runat="server" AutoGenerateRows="False" CellPadding="4" DataKeyNames="id" DataSourceID="SqlDataSource1videokaard" DefaultMode="Insert" ForeColor="#333333" GridLines="None" Height="50px" Width="125px" OnPageIndexChanging="DetailsView1_PageIndexChanging">
            <AlternatingRowStyle BackColor="White" />
            <CommandRowStyle BackColor="#C5BBAF" Font-Bold="True" />
            <EditRowStyle BackColor="#7C6F57" />
            <FieldHeaderStyle BackColor="#D0D0D0" Font-Bold="True" />
            <Fields>
                <asp:BoundField DataField="id" HeaderText="id" InsertVisible="False" ReadOnly="True" SortExpression="id" />
                <asp:BoundField DataField="tootja" HeaderText="tootja" SortExpression="tootja" />
                <asp:BoundField DataField="mudel" HeaderText="mudel" SortExpression="mudel" />
                <asp:BoundField DataField="kuupaev" HeaderText="kuupaev" SortExpression="kuupaev" />
                <asp:TemplateField HeaderText="videokaardkategooria" SortExpression="videokaardkategooriaId">
                    <EditItemTemplate>
                        <asp:TextBox ID="TextBox1" runat="server" Text='<%# Bind("videokaardkategooriaId") %>'></asp:TextBox>
                    </EditItemTemplate>
                    <InsertItemTemplate>
                        <asp:DropDownList ID="DropDownList1" runat="server" DataSourceID="SqlDataSource1videokaardd" DataTextField="videokaardkategooria" DataValueField="videokaardkategooriaId" SelectedValue='<%# Bind("videokaardkategooriaId") %>'>
                        </asp:DropDownList>
                        <asp:SqlDataSource ID="SqlDataSource1videokaardd" runat="server" ConnectionString="<%$ ConnectionStrings:videocardsMartinConnectionString1 %>" DeleteCommand="DELETE FROM [videokaardkategooria] WHERE [videokaardkategooriaId] = @videokaardkategooriaId" InsertCommand="INSERT INTO [videokaardkategooria] ([videokaardkategooria]) VALUES (@videokaardkategooria)" SelectCommand="SELECT [videokaardkategooriaId], [videokaardkategooria] FROM [videokaardkategooria]" UpdateCommand="UPDATE [videokaardkategooria] SET [videokaardkategooria] = @videokaardkategooria WHERE [videokaardkategooriaId] = @videokaardkategooriaId">
                            <DeleteParameters>
                                <asp:Parameter Name="videokaardkategooriaId" Type="Int32" />
                            </DeleteParameters>
                            <InsertParameters>
                                <asp:Parameter Name="videokaardkategooria" Type="String" />
                            </InsertParameters>
                            <UpdateParameters>
                                <asp:Parameter Name="videokaardkategooria" Type="String" />
                                <asp:Parameter Name="videokaardkategooriaId" Type="Int32" />
                            </UpdateParameters>
                        </asp:SqlDataSource>
                    </InsertItemTemplate>
                    <ItemTemplate>
                        <asp:Label ID="Label1" runat="server" Text='<%# Bind("videokaardkategooriaId") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:CommandField ShowInsertButton="True" DeleteText="Loobu" InsertText="Lisa" CancelText="Loobu" />
            </Fields>
            <FooterStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
            <HeaderStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
            <PagerStyle BackColor="#666666" ForeColor="White" HorizontalAlign="Center" />
            <RowStyle BackColor="#E3EAEB" />
        </asp:DetailsView>
        <asp:SqlDataSource ID="SqlDataSource1videokaard" runat="server" ConnectionString="<%$ ConnectionStrings:videocardsMartinConnectionString1 %>" DeleteCommand="DELETE FROM [videokaardid] WHERE [id] = @id" InsertCommand="INSERT INTO [videokaardid] ([tootja], [mudel], [kuupaev], [videokaardkategooriaId]) VALUES (@tootja, @mudel, @kuupaev, @videokaardkategooriaId)" SelectCommand="SELECT * FROM [videokaardid]" UpdateCommand="UPDATE [videokaardid] SET [tootja] = @tootja, [mudel] = @mudel, [kuupaev] = @kuupaev, [videokaardkategooriaId] = @videokaardkategooriaId WHERE [id] = @id">
            <DeleteParameters>
                <asp:Parameter Name="id" Type="Int32" />
            </DeleteParameters>
            <InsertParameters>
                <asp:Parameter Name="tootja" Type="String" />
                <asp:Parameter Name="mudel" Type="String" />
                <asp:Parameter Name="kuupaev" Type="DateTime" />
                <asp:Parameter Name="videokaardkategooriaId" Type="Int32" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="tootja" Type="String" />
                <asp:Parameter Name="mudel" Type="String" />
                <asp:Parameter Name="kuupaev" Type="DateTime" />
                <asp:Parameter Name="videokaardkategooriaId" Type="Int32" />
                <asp:Parameter Name="id" Type="Int32" />
            </UpdateParameters>
        </asp:SqlDataSource>
    </p>
    </main>
</asp:Content>
