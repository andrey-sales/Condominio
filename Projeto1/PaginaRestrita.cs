using System;
using System.Web.SessionState;
using System.Web.UI;

namespace Projeto1
{
    public class PaginaRestrita : Page
    {
        const string Chave = "Logado";

        public static void Entrar(HttpSessionState sessao)
        {
            sessao[Chave] = true;
        }

        protected override void OnPreInit(EventArgs e)
        {
            Response.Cache.SetNoStore();
            if (Session[Chave] == null)
            {
                Response.Redirect("Home.aspx");
            }
            base.OnPreInit(e);
        }
    }
}
