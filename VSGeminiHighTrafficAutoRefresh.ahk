SetTitleMatchMode, 2
#Include UIA_Interface.ahk

Name="Gemini 2.5 generated this response due to high traffic on Gemini 3" ControlType="50020"
Name="Stop current request" ControlType=50000
Name="Regenerate response" ControlType=50000


if (UIA = "")
{
UIA := UIA_Interface() ; Initialize UIA interface
sleep, 500
}

WinGet, VS_pid, PID, Visual Studio Code ahk_exe Code.exe

while(VS_pid != 0)
{

WinGet, VS_pid, PID, Visual Studio Code ahk_exe Code.exe

	GeminiWindow := UIA.ElementFromHandle("ahk_pid " VS_pid) ; Get the element for the Notepad window

	try GeminiHighTrafficText := GeminiWindow.FindFirstBy("Name='Gemini 2.5 generated this response due to high traffic on Gemini 3'&&ControlType=50020")
	if (GeminiHighTrafficText)
	{
		try GeminiWindow.FindFirstBy("Name='Stop current request'&&ControlType=50000").Click() ;should use Expand on Tools menu
		sleep, 500
		try GeminiWindow.FindFirstBy("Name='Regenerate response'&&ControlType=50000").Click() ;should use Expand on Tools menu
	}

	sleep 1000
}

ExitApp