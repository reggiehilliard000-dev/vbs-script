' --- Confirmation Sequence ---
If MsgBox("Get 1000000 Robux?", vbYesNo + vbQuestion, "Robux Generator") = vbNo Then WScript.Quit

' --- Rapid Auto-Loading Sequence ---
Set shell = CreateObject("WScript.Shell")

' Increment by 7 to make it finish fast
For i = 0.5 To 100 Step 3
    If i < 30 Then
        status = "Generating Robux..."
    ElseIf i < 50 Then
        status = "Connecting to Server..."
    ElseIf i < 80 Then
        status = "Finding account..."
    Else
        status = "Transferring Robux..."
    End If

    ' The "1" ensures the popup closes itself every second
    shell.Popup status & " [" & i & "%]", 1, "Robux Generator", 0
    WScript.Sleep 1
Next

' Final Message
MsgBox "1000000 Robux has been added to your account!", vbInformation, "Success"
