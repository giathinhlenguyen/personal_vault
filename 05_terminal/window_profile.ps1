$remoteServer = '' # Set to user@host in the local PowerShell profile.
$remoteHome = '.'  # Remote home directory; change only when needed.

function Get-RemoteServer {
  if ([string]::IsNullOrWhiteSpace($script:remoteServer)) {
    throw 'Set $remoteServer to user@host in your local PowerShell profile first.'
  }
  return $script:remoteServer
}

function Copy-FromServer {
  param(
    [Parameter(Mandatory)]
    [string]$RemotePath
  )

  $server = Get-RemoteServer
  scp -r "${server}:$RemotePath" .
}

Set-Alias copyfromserver Copy-FromServer

function Copy-ToServer {
  param(
    [Parameter(Mandatory)]
    [string]$LocalPath,

    [string]$RemoteDirectory = $script:remoteHome
  )

  $server = Get-RemoteServer
  scp "$LocalPath" "${server}:$RemoteDirectory"
}

Set-Alias copytoserver Copy-ToServer

function Connect-Server {
  ssh (Get-RemoteServer) -X
}

Set-Alias connectserver Connect-Server
