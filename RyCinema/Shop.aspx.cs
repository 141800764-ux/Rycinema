using System;
using System.Web.UI.WebControls;

namespace RyCinema
{
    public partial class Shop : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void DataList1_ItemCommand(object source, DataListCommandEventArgs e)
        {
            if (e.CommandName == "SelectMovie")
            {
                // Store MovieCode in session
                Session["MovieCode"] = e.CommandArgument.ToString();
                Response.Redirect("ProductDetails.aspx");
            }
        }
    }
}
