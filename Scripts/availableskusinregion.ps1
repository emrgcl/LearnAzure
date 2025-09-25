$locations =  @("westeurope")
#Do not change the VM SKUs below
$VmSkus = "Standard_E8s_v5", "Standard_E8s_v4", "Standard_E8s_v3"
$Result = $locations | ForEach-Object -ThrottleLimit 10 -Parallel {
    Get-AzComputeResourceSku -Location $_  | Where-Object {$_.ResourceType -eq "virtualMachines" -and $_.name -in $using:VmSkus}
}
$Result | Select-Object -Property Location, Name, Tier, Size, Family | ft -AutoSize