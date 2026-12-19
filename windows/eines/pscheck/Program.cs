// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 CineOliva contributors · https://github.com/losimo/CineOliva
using System; using System.Linq; using System.Management.Automation.Language;
var ast = Parser.ParseFile(args[0], out Token[] tokens, out ParseError[] errors);
foreach (var e in errors) Console.WriteLine($"ERROR línia {e.Extent.StartLineNumber}:{e.Extent.StartColumnNumber} {e.Message}  >> {e.Extent.Text}");
Console.WriteLine(errors.Length == 0 ? "SINTAXI OK" : $"{errors.Length} error(s)");
return errors.Length == 0 ? 0 : 1;
