<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>

<%@ Register Assembly="Infragistics45.Web.v19.2, Version=19.2.20192.17, Culture=neutral, PublicKeyToken=7dd5c3163f2cd0cb" Namespace="Infragistics.Web.UI" TagPrefix="ig" %>
<%@ Register Assembly="Infragistics45.Web.v19.2, Version=19.2.20192.17, Culture=neutral, PublicKeyToken=7dd5c3163f2cd0cb" Namespace="Infragistics.Web.UI.GridControls" TagPrefix="ig" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jquery/1.10.2/jquery.min.js"></script>
    <script type="text/javascript" src="http://ajax.googleapis.com/ajax/libs/jqueryui/1.10.3/jquery-ui.min.js"></script>
    <script type="text/javascript">
        function DeleteFirstRow() {
            var grid = ig_controls.WebDataGrid1;
            var delBehav = grid.get_behaviors().get_editingCore().get_behaviors().get_rowDeleting();
            var rowToDelete = grid.get_rows().get_row(0);

            var rowsToBeDeleted = new Array();
            rowsToBeDeleted[0] = rowToDelete;

            delBehav.deleteRows(rowsToBeDeleted);

            grid.get_behaviors().get_editingCore().commit();
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:ScriptManager ID="ScriptManager1" runat="server" EnableScriptGlobalization="true"></asp:ScriptManager>

            <input type="button" value="Delete first row and commit changes" onclick="DeleteFirstRow()" />
            <br />
            <ig:WebDataGrid ID="WebDataGrid1" runat="server" AutoGenerateColumns="False"
                Height="425px" Width="800px" DataSourceID="SqlDataSource1" DataKeyFields="EmployeeID">
                <Columns>
                    <ig:BoundDataField Key="EmployeeID"
                        DataFieldName="EmployeeID">
                        <Header Text="EmployeeID">
                        </Header>
                    </ig:BoundDataField>
                    <ig:BoundDataField Key="LastName"
                        DataFieldName="LastName">
                        <Header Text="LastName">
                        </Header>
                    </ig:BoundDataField>
                    <ig:BoundDataField DataFieldName="FirstName" Key="FirstName" Header-Text="Department">
                        <Header Text="FirstName"></Header>
                    </ig:BoundDataField>
                    <ig:BoundDataField Key="Title"
                        DataFieldName="Title">
                        <Header Text="Title">
                        </Header>
                    </ig:BoundDataField>
                    <ig:BoundDataField DataFieldName="BirthDate" Key="BirthDate">
                        <Header Text="BirthDate">
                        </Header>
                    </ig:BoundDataField>
                    <ig:BoundDataField DataFieldName="Address" Key="Address">
                        <Header Text="Address">
                        </Header>
                    </ig:BoundDataField>

                </Columns>
                <Behaviors>
                    <ig:Paging Enabled="true" PageSize="50">
                    </ig:Paging>
                    <ig:EditingCore BatchUpdating="true">
                        <Behaviors>
                            <ig:RowAdding></ig:RowAdding>
                            <ig:RowDeleting ShowDeleteButton="True">
                            </ig:RowDeleting>
                        </Behaviors>
                    </ig:EditingCore>
                    <ig:Selection CellClickAction="Row" RowSelectType="Single">
                    </ig:Selection>
                    <ig:RowSelectors>
                    </ig:RowSelectors>
                </Behaviors>
            </ig:WebDataGrid>
            <br />
            <asp:Button runat="server" ID="commitBtn" Text="Save changes" />

            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                SelectCommand="SELECT [EmployeeID], [LastName], [FirstName], [Title], [BirthDate], [Address] FROM [Employees] ORDER BY [EmployeeID] DESC" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" DeleteCommand="DELETE FROM [Employees] WHERE [EmployeeID] = ?" InsertCommand="INSERT INTO [Employees] ([EmployeeID], [LastName], [FirstName], [Title], [BirthDate], [Address]) VALUES (?, ?, ?, ?, ?, ?)" UpdateCommand="UPDATE [Employees] SET [LastName] = ?, [FirstName] = ?, [Title] = ?, [BirthDate] = ?, [Address] = ? WHERE [EmployeeID] = ?">
                <DeleteParameters>
                    <asp:Parameter Name="EmployeeID" Type="Int32" />
                </DeleteParameters>
                <InsertParameters>
                    <asp:Parameter Name="EmployeeID" Type="Int32" />
                    <asp:Parameter Name="LastName" Type="String" />
                    <asp:Parameter Name="FirstName" Type="String" />
                    <asp:Parameter Name="Title" Type="String" />
                    <asp:Parameter Name="BirthDate" Type="DateTime" />
                    <asp:Parameter Name="Address" Type="String" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="LastName" Type="String" />
                    <asp:Parameter Name="FirstName" Type="String" />
                    <asp:Parameter Name="Title" Type="String" />
                    <asp:Parameter Name="BirthDate" Type="DateTime" />
                    <asp:Parameter Name="Address" Type="String" />
                    <asp:Parameter Name="EmployeeID" Type="Int32" />
                </UpdateParameters>
            </asp:SqlDataSource>
        </div>
    </form>
</body>
</html>
