using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace RyCinema
{
    public partial class Delete : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            GridView1.Visible = true;
        }

        protected void Btndelete_Click(object sender, EventArgs e)
        {
            GridView1.DataBind();
            lbldeleterecord.Visible = true;
            BtnCancel.Visible = true;
            BtnConfirm.Visible = true;
        }

        protected void BtnConfirm_Click(object sender, EventArgs e)
        {
            SqlDataSource1.Delete();
            lblyourRECdeleted.Visible = true;
            lbldeleterecord.Visible = false;
        }

        protected void BtnCancel_Click(object sender, EventArgs e)
        {
            lbldeleterecord.Visible = false;
            BtnCancel.Visible = false;
            BtnConfirm.Visible = false;
            lblRecCancelled.Visible = true;
        }
        //DELETE BY PRODUCT CODE
    }
}