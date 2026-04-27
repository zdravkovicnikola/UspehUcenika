<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Grafika.aspx.cs" Inherits="UspehUcenika.Grafika" %>

<%@ Register assembly="System.Web.DataVisualization, Version=4.0.0.0, Culture=neutral, PublicKeyToken=31bf3856ad364e35" namespace="System.Web.UI.DataVisualization.Charting" tagprefix="asp" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
      <%--<link rel="stylesheet" href="~/Content/Style.css" />--%>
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
        <asp:HyperLink ID="HyperLink3" NavigateUrl="~/OAutoru.aspx" runat="server">O autoru</asp:HyperLink>
    </div>
   <div class="footer" style="position:absolute; bottom:0px; width:100%;">
&copy Osnovna škola "Sonja Marinković"
   </div>
  
        </div>
        
        <asp:Chart ID="Chart1" runat="server" DataSourceID="SqlDataSource2">
            <Series>
                <asp:Series Name="Series1" XValueMember="Razred" YValueMembers="prosek">
                </asp:Series>
            </Series>
            <ChartAreas>
                <asp:ChartArea Name="ChartArea1">
                </asp:ChartArea>
            </ChartAreas>
        </asp:Chart>
        <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:SkolaConnectionString4 %>" ProviderName="<%$ ConnectionStrings:SkolaConnectionString4.ProviderName %>" SelectCommand="SELECT * FROM [uspeh]"></asp:SqlDataSource>
        <asp:SqlDataSource ID="SqlDataSource1" runat="server"></asp:SqlDataSource>
        
    </form>
</body>
</html>
