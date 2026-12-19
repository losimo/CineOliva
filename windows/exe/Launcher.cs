// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 CineOliva contributors · https://github.com/losimo/CineOliva
// Executable del Descarregador de videos.
// Porta DescarregadorVideos.ps1 incrustat i l'executa amb el motor de Windows PowerShell 5.1
// dins del mateix proces: no obre powershell.exe ni depen de la politica d'execucio del sistema.
// Escrit en C# 5 perque el compila el csc.exe que ve amb .NET Framework 4.8 (Windows 11).

using System;
using System.IO;
using System.Reflection;
using System.Text;
using System.Threading;
using System.Windows.Forms;
using System.Management.Automation;
using System.Management.Automation.Runspaces;
using Microsoft.PowerShell;

[assembly: AssemblyTitle("Descarregador de vídeos")]
[assembly: AssemblyDescription("Descarrega vídeos i àudio amb yoinks / yt-dlp")]
[assembly: AssemblyProduct("Descarregador de vídeos")]
[assembly: AssemblyVersion("1.2.0.0")]
[assembly: AssemblyFileVersion("1.2.0.0")]
[assembly: AssemblyInformationalVersion("1.2.0")]

namespace Descarregador
{
    static class Program
    {
        const string ResourceName = "DescarregadorVideos.ps1";
        const string Title = "Descarregador de vídeos";

        [STAThread]
        static int Main(string[] args)
        {
            Application.EnableVisualStyles();
            Application.SetCompatibleTextRenderingDefault(false);

            string script;
            try
            {
                using (Stream s = Assembly.GetExecutingAssembly().GetManifestResourceStream(ResourceName))
                {
                    if (s == null) throw new InvalidOperationException("L'executable no conté l'script " + ResourceName + ". Torna'l a compilar.");
                    using (StreamReader r = new StreamReader(s, Encoding.UTF8, true)) { script = r.ReadToEnd(); }
                }
            }
            catch (Exception ex)
            {
                Fatal(ex.Message, null);
                return 1;
            }

            StringBuilder errors = new StringBuilder();
            try
            {
                InitialSessionState iss = InitialSessionState.CreateDefault();
                // Equivalent a "-ExecutionPolicy Bypass", nomes per a aquest proces
                iss.ExecutionPolicy = ExecutionPolicy.Bypass;

                using (Runspace rs = RunspaceFactory.CreateRunspace(iss))
                {
                    // WinForms necessita STA; l'script s'executa al fil principal
                    rs.ApartmentState = ApartmentState.STA;
                    rs.ThreadOptions = PSThreadOptions.UseCurrentThread;
                    rs.Open();

                    using (PowerShell ps = PowerShell.Create())
                    {
                        ps.Runspace = rs;
                        ps.AddScript(script);
                        ps.Invoke();

                        // Errors no fatals: nomes es guarden al registre
                        foreach (ErrorRecord er in ps.Streams.Error)
                        {
                            errors.AppendLine(Describe(er));
                        }
                    }
                }
            }
            catch (ParseException ex)
            {
                StringBuilder sb = new StringBuilder("L'script té errors de sintaxi:\r\n\r\n");
                foreach (var pe in ex.Errors)
                {
                    sb.AppendFormat("Línia {0}, columna {1}: {2}\r\n", pe.Extent.StartLineNumber, pe.Extent.StartColumnNumber, pe.Message);
                }
                Fatal(sb.ToString(), errors);
                return 2;
            }
            catch (RuntimeException ex)
            {
                Fatal(Describe(ex.ErrorRecord), errors);
                return 3;
            }
            catch (Exception ex)
            {
                Fatal(ex.ToString(), errors);
                return 4;
            }

            if (errors.Length > 0) WriteLog(errors.ToString());
            return 0;
        }

        static string Describe(ErrorRecord er)
        {
            if (er == null) return "(error desconegut)";
            string pos = er.InvocationInfo != null ? er.InvocationInfo.PositionMessage : "";
            return er.ToString() + "\r\n" + pos;
        }

        static string LogPath()
        {
            string dir = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData), "DescarregadorVideos");
            Directory.CreateDirectory(dir);
            return Path.Combine(dir, "errors.log");
        }

        static string WriteLog(string text)
        {
            try
            {
                string path = LogPath();
                File.AppendAllText(path, "==== " + DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss") + " ====\r\n" + text + "\r\n", Encoding.UTF8);
                return path;
            }
            catch { return null; }
        }

        static void Fatal(string message, StringBuilder extra)
        {
            string all = message;
            if (extra != null && extra.Length > 0) all += "\r\n\r\nAltres errors:\r\n" + extra.ToString();
            string path = WriteLog(all);
            string text = message;
            if (text.Length > 1500) text = text.Substring(0, 1500) + "…";
            if (path != null) text += "\r\n\r\nDetalls guardats a:\r\n" + path;
            MessageBox.Show(text, Title, MessageBoxButtons.OK, MessageBoxIcon.Error);
        }
    }
}
