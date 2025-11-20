using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace RyCinema
{
    public partial class Home : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }


        protected void DataList1_ItemCommand(object source, DataListCommandEventArgs e)
        {

        }

        protected void Btnsearch_Click1(object sender, EventArgs e)
        {
            Session["search"] = txtsearch.Text;
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            Response.Redirect("ReviewPage.aspx");
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            Response.Redirect("AdminPage.aspx");
        }
    }
}