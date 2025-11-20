using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace RyCinema
{
    public partial class ReviewPage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int newid = 1;
                if (GridView1.Rows.Count > 0)
                {
                    int maxid = 0;
                    foreach (GridViewRow row in GridView1.Rows)
                    {
                        int currentID = Convert.ToInt32(row.Cells[0].Text);
                        if (currentID > maxid)
                            maxid = currentID;
                    }
                    newid = maxid + 1;


                }
                ViewState["NextUserID"] = newid;
                txtId.Text = newid.ToString();
            }
        }

        protected void BtnAddComment_Click(object sender, EventArgs e)
        {
            
            SqlDataSource1.Insert();
            lblSaved.Visible = true;
            txtId.Text = " ";
            txtName.Text = " ";
            Response.Redirect("ReviewPage.aspx");
        }
    }
}