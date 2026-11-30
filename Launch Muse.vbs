Option Explicit

Dim fso, shell, appDir, electronExe, mainEntry, exitCode

Set fso = CreateObject("Scripting.FileSystemObject")
Set shell = CreateObject("WScript.Shell")

appDir = fso.GetParentFolderName(WScript.ScriptFullName)
electronExe = fso.BuildPath(appDir, "node_modules\electron\dist\electron.exe")
mainEntry = fso.BuildPath(appDir, "dist\main\index.js")

If Not fso.FileExists(electronExe) Then
    MsgBox "Electron is not installed yet." & vbCrLf & vbCrLf & _
           "Please run 'npm install' in:" & vbCrLf & appDir, _
           vbExclamation, "Muse Desktop Launcher"
    WScript.Quit 1
End If

shell.CurrentDirectory = appDir

If Not fso.FileExists(mainEntry) Then
    exitCode = shell.Run("cmd.exe /c npm.cmd run compile", 0, True)
    If exitCode <> 0 Or Not fso.FileExists(mainEntry) Then
        MsgBox "Failed to compile Muse Desktop (exit code " & exitCode & ")." & vbCrLf & _
               "Try running 'npm run compile' in a terminal to see details.", _
               vbCritical, "Muse Desktop Launcher"
        WScript.Quit exitCode
    End If
End If

shell.Run """" & electronExe & """ .", 0, False
