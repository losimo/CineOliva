// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 CineOliva contributors · https://github.com/losimo/CineOliva
// Ús: pstest <script.ps1> <nom-funcio> <proves.ps1>
// Carrega només la funció indicada (sense executar la resta de l'script) i executa les proves.
using System; using System.IO; using System.Linq; using System.Management.Automation; using System.Management.Automation.Language;
var ast = Parser.ParseFile(args[0], out _, out ParseError[] errs);
if (errs.Length > 0) { Console.WriteLine("Errors de sintaxi"); return 1; }
var fn = ast.FindAll(a => a is FunctionDefinitionAst f && f.Name == args[1], true).Cast<FunctionDefinitionAst>().FirstOrDefault();
if (fn == null) { Console.WriteLine("No trobo la funció " + args[1]); return 1; }
using var ps = PowerShell.Create();
ps.AddScript(fn.Extent.Text + "\n" + File.ReadAllText(args[2]));
foreach (var o in ps.Invoke()) Console.WriteLine(o);
foreach (var e in ps.Streams.Error) Console.WriteLine("ERROR: " + e);
return ps.Streams.Error.Count == 0 ? 0 : 1;
