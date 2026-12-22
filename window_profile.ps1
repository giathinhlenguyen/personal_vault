  function Copy-ServerToLocal {
      param(
          [Parameter(Mandatory)]
          [string]$RemotePath
      )

      $server = "thinhl@den-glogxp-0036.amperecomputing.com"
      scp -r "${server}:$RemotePath" .
  }

  Set-Alias topc Copy-ServerToLocal

  
  function Copy-LocalToServer {
      param(
          [Parameter(Mandatory)]
          [string]$LocalPath,

          [string]$RemoteDirectory = "/home/thinhl/"
      )

      $server = "thinhl@den-glogxp-0036.amperecomputing.com"
      scp $LocalPath "${server}:$RemoteDirectory/"
  }

  Set-Alias toserver Copy-LocalToServer

  function SshConnect {
    ssh thinhl@den-glogxp-0036.amperecomputing.com -X
  }
  Set-Alias connect SshConnect