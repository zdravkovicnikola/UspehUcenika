<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Pocetna.aspx.cs" Inherits="UspehUcenika.Pocetna" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
      <link rel="stylesheet" type="text/css" href="~/Content/Style.css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="wrapper">
   
    <div class="header">
        Uspeh učenika
    </div>


    <div class="menu">
        <asp:HyperLink ID="HyperLink1" NavigateUrl="~/Pocetna.aspx" runat="server">Početna</asp:HyperLink>
        <asp:HyperLink ID="HyperLink2" NavigateUrl="~/Grafika.aspx" runat="server">Grafika</asp:HyperLink>
        <asp:HyperLink ID="HyperLink3" NavigateUrl="~/WebForm3.aspx" runat="server">O autoru</asp:HyperLink>
    </div>
                                       <div class="footer" style="position:absolute; bottom:0px; width:100%;">
© Osnovna škola "Sonja Marinković"
   </div>
  
    <div class="content">
     
        <asp:GridView ID="GridView2" runat="server" AutoGenerateColumns="False" BackColor="White" BorderColor="#3366CC" BorderStyle="None" BorderWidth="1px" CellPadding="4" DataSourceID="SqlDataSource1">
            <Columns>
                <asp:BoundField DataField="Razred" HeaderText="Razred" SortExpression="Razred" />
                <asp:BoundField DataField="Odlican" HeaderText="Odlican" SortExpression="Odlican" />
                <asp:BoundField DataField="Vrlodobar" HeaderText="Vrlodobar" SortExpression="Vrlodobar" />
                <asp:BoundField DataField="Dobar" HeaderText="Dobar" SortExpression="Dobar" />
                <asp:BoundField DataField="Dovoljan" HeaderText="Dovoljan" SortExpression="Dovoljan" />
                <asp:BoundField DataField="Nedovoljan" HeaderText="Nedovoljan" SortExpression="Nedovoljan" />
                <asp:BoundField DataField="prosek" HeaderText="prosek" SortExpression="prosek" />
            </Columns>
            <FooterStyle BackColor="#99CCCC" ForeColor="#003399" />
            <HeaderStyle BackColor="#003399" Font-Bold="True" ForeColor="#CCCCFF" />
            <PagerStyle BackColor="#99CCCC" ForeColor="#003399" HorizontalAlign="Left" />
            <RowStyle BackColor="White" ForeColor="#003399" />
            <SelectedRowStyle BackColor="#009999" Font-Bold="True" ForeColor="#CCFF99" />
            <SortedAscendingCellStyle BackColor="#EDF6F6" />
            <SortedAscendingHeaderStyle BackColor="#0D4AC4" />
            <SortedDescendingCellStyle BackColor="#D6DFDF" />
            <SortedDescendingHeaderStyle BackColor="#002876" />
        </asp:GridView>
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:SkolaConnectionString4 %>" SelectCommand="SELECT * FROM [uspeh] ORDER BY [prosek] DESC"></asp:SqlDataSource>
     
        <br />
        <br /><br />


            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="True" BackColor="White" BorderColor="#999999" BorderStyle="None" BorderWidth="1px" CellPadding="3" GridLines="Vertical" AllowSorting="True" OnSorting="GridView1_Sorting1">
                <AlternatingRowStyle BackColor="#DCDCDC" />
                <FooterStyle BackColor="#CCCCCC" ForeColor="Black" />
                <HeaderStyle BackColor="#000084" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="#999999" ForeColor="Black" HorizontalAlign="Center" />
                <RowStyle BackColor="#EEEEEE" ForeColor="Black" />
                <SelectedRowStyle BackColor="#008A8C" Font-Bold="True" ForeColor="White" />
                <SortedAscendingCellStyle BackColor="#F1F1F1" />
                <SortedAscendingHeaderStyle BackColor="#0000A9" />
                <SortedDescendingCellStyle BackColor="#CAC9C9" />
                <SortedDescendingHeaderStyle BackColor="#000065" />
            </asp:GridView>
        <br />
        <br />
        </div>
                            
    </form>
</body>
</html>
