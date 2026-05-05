<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="Figura_20_19_6376115.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            <asp:SqlDataSource ID="sdsListBoxProduct" runat="server" ConnectionString="<%$ ConnectionStrings:SportsPlay %>" OnSelecting="SqlDataSource1_Selecting" SelectCommand="SELECT ProductID, Product 
FROM Product WHERE Product LIKE '%' + @Product + '%' 
ORDER BY Product">
                <SelectParameters>
                    <asp:ControlParameter ControlID="txtProduct" DefaultValue="%" Name="Product" PropertyName="Text" Type="String" />
                </SelectParameters>
            </asp:SqlDataSource>
            <br />
        </div>
        &nbsp;<asp:Label ID="Label1" runat="server" Text="Product"></asp:Label>
        <br />
        <asp:TextBox ID="txtProduct" runat="server"></asp:TextBox>
&nbsp;<asp:Button ID="btnFilter" runat="server" Text="Filter" />
        <br />
        <asp:ListBox ID="libProduct" runat="server" DataSourceID="sdsListBoxProduct" DataTextField="Product" DataValueField="ProductID" Rows="7"></asp:ListBox>
        <br />
    </form>
</body>
</html>
