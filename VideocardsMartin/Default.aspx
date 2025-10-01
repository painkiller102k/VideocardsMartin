<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="VideocardsMartin._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <main>
        <div class="row">
            <section class="col-md-4" aria-labelledby="hostingTitle">
                <h1>
                    &nbsp;Videokaardid Info</h1>
                <p>
                    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CellPadding="4" DataSourceID="SqlDataSource1videokaard" ForeColor="#333333" GridLines="None">
                        <AlternatingRowStyle BackColor="White" />
                        <Columns>
                            <asp:BoundField DataField="tootja" HeaderText="tootja" SortExpression="tootja" />
                            <asp:BoundField DataField="mudel" HeaderText="mudel" SortExpression="mudel" />
                            <asp:BoundField DataField="kuupaev" HeaderText="kuupaev" SortExpression="kuupaev" DataFormatString="{0:d}" />
                            <asp:BoundField DataField="videokaardkategooria" HeaderText="videokaardkategooria" SortExpression="videokaardkategooria" />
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
                    <asp:SqlDataSource ID="SqlDataSource1videokaard" runat="server" ConnectionString="<%$ ConnectionStrings:videocardsMartinConnectionString1 %>" SelectCommand="SELECT videokaardid.tootja, videokaardid.mudel, videokaardid.kuupaev, videokaardkategooria.videokaardkategooria FROM videokaardid INNER JOIN videokaardkategooria ON videokaardid.videokaardkategooriaId = videokaardkategooria.videokaardkategooriaId"></asp:SqlDataSource>
                </p>
            </section>
        </div>
    </main>

</asp:Content>
