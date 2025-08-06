param(
   [Parameter(Mandatory=$true, HelpMessage="Specifies the name of the vcenter to connect to.")]
   [string]$VCenter, 

   [Parameter(Mandatory=$true, HelpMessage="Specifies the username to connect with.")]   
   [string]$User,

   [Parameter(Mandatory=$true, HelpMessage="Specifies the password for the user")]   
   [string]$Password, 

   [Parameter(Mandatory=$false, HelpMessage="Skip ")]
   [switch]$SkipSSLVerify
)

if ($SkipSSLVerify){
  Set-PowerCLIConfiguration -InvalidCertificateAction Ignore -Confirm:$false > Out-Null
}

Connect-ViServer -Server $VCenter -User $User -Password $Password > Out-Null



foreach ($vm in Get-VM){
  $vm.ExtensionData.Config | Get-Member
  $vmedc = $vm.ExtensionData.Config
  Write-Host $vm.Id,$vm.Name,$vm.NumCPU,$vm.CoresPerSocket,$vm.MemoryMB,$vm.Folder,$vm.ProvisionedSpaceGB,$vmedc.ChangeTrackingEnabled

  # Get the VM ID (mo-ref)
  $vm_id = $vm.Id

  # Get the VM Name
  $vm_name = $vm.Name

  # Total number CPU 
  $vm_cpu = $vm.NumCPU

  # Get CPU/Socket 
  $vm_cpu_socket = $vm.CoresPerSocket

  # Get VM Memory in MV 
  $vm_mem = $vm.MemoryMB 

  # Get the VM Folder
  $vm_folder = $vm.Folder


  break;
}
