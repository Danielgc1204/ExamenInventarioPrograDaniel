<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Articulos.aspx.cs" Inherits="ExamenInventarioProgra.Articulos" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <link href="css/Estilo.css" rel="stylesheet" />
    <title></title>
</head>
<body>
    <form id="form1" runat="server">

        <div>
            <ul>
                <li><a class="active" href="#home">Inicio</a></li>
                <li><a href="TiposArticulos.aspx">Tipo Articulos</a></li>
                <li><a href="Bodega.aspx">Bodegas</a></li>
                <li><a href="Articulos.aspx">Articulos</a></li>
            </ul>
        </div>
        <div>
            <h2>Catalogo de Articulos</h2>
        </div>

        <div>
            <asp:GridView ID="GridView1" runat="server"></asp:GridView>
        </div>

        <div>
            <label>Codigo: </label>
            <asp:TextBox ID="tcodigo" runat="server"></asp:TextBox>
            <br />
            <label>Descripcion:</label>
            <asp:TextBox ID="tdescripcion" runat="server"></asp:TextBox>
            <br />
            <label>Precio:</label>
            <asp:TextBox ID="tprecio" runat="server"></asp:TextBox>
            <br />
            <label>Cantidad:</label>
            <asp:TextBox ID="tcantidad" runat="server"></asp:TextBox>
            
            <br />
        </div>


        <div>
            <asp:Button ID="bguardar" runat="server" Text="Guardar" OnClick="bguardar_Click" />
            <asp:Button ID="bmodificar" runat="server" Text="Modificar" OnClick="bguardar_Click" />
            <asp:Button ID="beliminar" runat="server" Text="Eliminar" OnClick="bguardar_Click" />
        </div>


    </form>
</body>
</html>
