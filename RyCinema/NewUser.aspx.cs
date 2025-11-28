using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;

namespace RyCinema
{
    public partial class NewUser : System.Web.UI.Page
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
                txtid.Text = newid.ToString();
            }
        }

        protected void BtnAddnew_Click(object sender, EventArgs e)
        {
            //FILE UPLOAD TO FOLDER
            if (fu.PostedFile != null)
            {
                string image = Path.GetFileName(fu.PostedFile.FileName);
                txtimage.Text = "images/" + image;

                fu.SaveAs(Server.MapPath("Images/" + image));
            }
            SqlDataSource1.Insert();
            lblSaved.Visible = true;
            txtid.Text = " ";
            txtTitle.Text = " ";
        }
    }
}