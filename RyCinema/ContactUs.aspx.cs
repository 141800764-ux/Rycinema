using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace RyCinema
{
    public partial class ContactUs : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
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
        }

        protected void Btnmessage_Click(object sender, EventArgs e)
        {
            {
                lblclickmessage.Visible = true;
                SqlDataSource1.Insert();
                txtId.Text = " ";
                txtName.Text = " ";

            }
        }
    }
}