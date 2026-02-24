Add-Type -AssemblyName System.Speech

$voice = New-Object System.Speech.Synthesis.SpeechSynthesizer
$recognizer = New-Object System.Speech.Recognition.SpeechRecognitionEngine
$recognizer.SetInputToDefaultAudioDevice()
$recognizer.LoadGrammar((New-Object System.Speech.Recognition.DictationGrammar))

$logPath = Join-Path $PSScriptRoot "ptt-log.txt"

Write-Host "Push-to-talk ready."
Write-Host "Press ENTER to speak. Press Q then ENTER to quit."
$voice.Speak("Push to talk is ready")

while ($true) {
    $cmd = Read-Host ">"
    if ($cmd -match '^(q|quit|exit)$') {
        $voice.Speak("Push to talk stopped")
        break
    }

    Write-Host "Listening... (speak now)"
    $voice.SpeakAsyncCancelAll()

    try {
        $result = $recognizer.Recognize()
        if ($result -and $result.Text) {
            $text = $result.Text.Trim()
            $line = "[{0}] {1}" -f (Get-Date -Format "yyyy-MM-dd HH:mm:ss"), $text
            Add-Content -Path $logPath -Value $line

            Write-Host "You said: $text"
            $voice.Speak("You said")
            $voice.Speak($text)

            # Quick workflow: text is now in ptt-log.txt. You can paste/send it to me.
        } else {
            Write-Host "No speech detected."
            $voice.Speak("I did not catch that")
        }
    }
    catch {
        Write-Host "Mic/STT error: $($_.Exception.Message)"
        $voice.Speak("There was a microphone or speech recognition error")
    }
}
