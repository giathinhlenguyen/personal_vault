  function Copy-FromServer {
      param(
          [Parameter(Mandatory)]
          [string]$RemotePath
      )

      $server = "thinhl@den-glogxp-0036.amperecomputing.com"
      scp -r "${server}:$RemotePath" .
  }

  Set-Alias copy_from_server Copy-FromServer

  
  function Copy-ToServer {
      param(
          [Parameter(Mandatory)]
          [string]$LocalPath,

          [string]$RemoteDirectory = "/home/thinhl/"
      )

      $server = "thinhl@den-glogxp-0036.amperecomputing.com"
      scp $LocalPath "${server}:$RemoteDirectory/"
  }

  Set-Alias copy_to_server Copy-ToServer

  function Connect-Server {
    ssh thinhl@den-glogxp-0036.amperecomputing.com -X
  }
  Set-Alias connect_server Connect-Server
