using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.OleDb;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace UspehUcenika
{
    public partial class Pocetna : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string connStr = ConfigurationManager.ConnectionStrings["SkolaConnectionString"].ConnectionString;

                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = "SELECT * FROM uspeh";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    SqlDataAdapter adapter = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    adapter.Fill(dt);

                    ViewState["MojPodaci"] = dt;
                    GridView1.DataSource = dt;
                    GridView1.DataBind();
                }
            }
        }
        public SortDirection SortDir
        {
            get
            {
                if (ViewState["SortDir"] == null)
                    ViewState["SortDir"] = SortDirection.Ascending;
                return (SortDirection)ViewState["SortDir"];
            }
            set
            {
                ViewState["SortDir"] = value;
            }
        }

        protected void GridView1_Sorting1(object sender, GridViewSortEventArgs e)
        {
            string sortExp = e.SortExpression;
            string direction = string.Empty;
            if (SortDir == SortDirection.Ascending)
            {
                SortDir = SortDirection.Descending;
                direction = " DESC";
            }
            else
            {
                {
                    SortDir = SortDirection.Ascending;
                    direction = " ASC";
                }
            }
            DataTable dt = (DataTable)ViewState["MojPodaci"];
            if (dt != null)
            {
                dt.DefaultView.Sort = sortExp + direction;
                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
        }
    }
}