# Add git integration but disable file status to avoid delays
Import-Module posh-git
$GitPromptSettings.EnableFileStatus = $false
