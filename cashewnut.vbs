' Cashewnut Launcher - hides console window
Set WshShell = CreateObject("WScript.Shell")
WshShell.CurrentDirectory = Replace(WScript.ScriptFullName, WScript.ScriptName, "")
WshShell.Run "cashewnut.cmd", 0, False
