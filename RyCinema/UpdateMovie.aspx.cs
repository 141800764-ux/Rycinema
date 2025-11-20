using System;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
using System.IO; // For Path

namespace RyCinema
{
    public partial class UpdateMovie : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void Btnupdate_Click(object sender, EventArgs e)
        {
            if (txtFu.HasFile)
            {
                string imageName = Path.GetFileName(txtFu.FileName);
                txtMovieImage.Text = "Rycinema/" + imageName;

                // Save to project folder
                
            }

            SqlDataSource1.Update();
            lblupdate.Visible = true;
        }

        protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (GridView1.Rows.Count > 0)
            {
                txtId.Text = GridView1.Rows[0].Cells[0].Text;
                txtTitles.Text = GridView1.Rows[0].Cells[1].Text;
                txtDisciption.Text = GridView1.Rows[0].Cells[2].Text;
                txtMoviePrice.Text = GridView1.Rows[0].Cells[3].Text;
                txtAge.Text = GridView1.Rows[0].Cells[4].Text;
                txtStaring.Text = GridView1.Rows[0].Cells[5].Text;
                txtGenre.Text = GridView1.Rows[0].Cells[6].Text;
                txtMovieCode.Text = GridView1.Rows[0].Cells[7].Text;
                txtReleaseDate.Text = GridView1.Rows[0].Cells[8].Text;
                txtDuration.Text = GridView1.Rows[0].Cells[9].Text;
                txtDirectedBy.Text = GridView1.Rows[0].Cells[10].Text;
            }
        }
    }
}
