FROM registry.redhat.io/ubi10/ubi

RUN dnf install -y  https://github.com/PowerShell/PowerShell/releases/download/v7.5.2/powershell-7.5.2-1.rh.x86_64.rpm && \
    dnf clean all && \
    mkdir /scriptdir
RUN pwsh -Command "Set-PSRepository -Name 'PSGallery' -InstallationPolicy Trusted; Install-Module -Name VCF.PowerCLI -AcceptLicense" 
RUN pwsh -Command "Set-PowerCLIConfiguration -Scope User -ParticipateInCEIP \$false -Confirm:\$false" 
COPY Discover-VMs.ps1 /scriptdir

ENTRYPOINT ["/bin/pwsh", "/scriptdir/Discover-VMs.ps1"]
