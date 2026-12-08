using System;
using System.Windows.Forms;
using ClinicAppointmentSystem.Forms;

namespace ClinicAppointmentSystem;

internal static class Program
{
    [STAThread]
    private static void Main()
    {
        Application.EnableVisualStyles();
        Application.SetCompatibleTextRenderingDefault(false);

        // Login -> Main window -> (Logout) -> Login again
        while (true)
        {
            using (var login = new LoginForm())
            {
                if (login.ShowDialog() != DialogResult.OK) break;
            }

            using (var main = new MainForm())
            {
                main.ShowDialog();
                if (!main.LoggedOut) break;
            }
        }
    }
}
