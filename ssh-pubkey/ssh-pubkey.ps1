#!/usr/bin/env pwsh

# TODO: can we use some of this?
# https://github.com/PowerShell/openssh-portable/blob/latestw_all/contrib/win32/openssh/FixUserFilePermissions.ps1

if (!(Test-Path -Path "$Env:USERPROFILE/.ssh")) {
    New-Item -Path "$Env:USERPROFILE/.ssh" -ItemType Directory -Force | Out-Null
    #& icacls "$Env:USERPROFILE/.ssh" /inheritance:r
    #& icacls "$Env:USERPROFILE/.ssh" /grant:r "$Env:USERNAME":"(F)"
}

if (!(Test-Path -Path "$Env:USERPROFILE/.ssh/config")) {
    New-Item -Path "$Env:USERPROFILE/.ssh/config" -ItemType "file" -Value ""
    #& icacls "$Env:USERPROFILE/.ssh/config" /inheritance:r
    #& icacls "$Env:USERPROFILE/.ssh/config" /grant:r "$Env:USERNAME":"(F)"
}

#if (!(Test-Path -Path "$Env:USERPROFILE/.ssh/authorized_keys"))
#{
#    New-Item -Path "$Env:USERPROFILE/.ssh/authorized_keys" -ItemType "file" -Value ""
#    #& icacls "$Env:USERPROFILE/.ssh/authorized_keys" /inheritance:r
#    #& icacls "$Env:USERPROFILE/.ssh/authorized_keys" /grant:r "$Env:USERNAME":"(F)"
#}

# Primary key type: ecdsa P-384; fall back to an existing ed25519 key.
$my_keytype = 'ecdsa'
if ((!(Test-Path -Path "$Env:USERPROFILE/.ssh/id_ecdsa")) -and (Test-Path -Path "$Env:USERPROFILE/.ssh/id_ed25519")) {
    $my_keytype = 'ed25519'
}

if (($my_keytype -eq 'ecdsa') -and (!(Test-Path -Path "$Env:USERPROFILE/.ssh/id_ecdsa"))) {
    & ssh-keygen -t ecdsa -b 384 -f "$Env:USERPROFILE/.ssh/id_ecdsa" -q -N """"
    Write-Output ""
}

if (!(Test-Path -Path "$Env:USERPROFILE/.ssh/id_${my_keytype}.pub")) {
    & ssh-keygen -y -f "$Env:USERPROFILE/.ssh/id_${my_keytype}" > "$Env:USERPROFILE/.ssh/id_${my_keytype}.pub"
    Write-Output ""
}

# TODO use the comment (if any) for the name of the file
Write-Output ""
Write-Output "~/Downloads/id_${my_keytype}.$Env:USERNAME.pub"
Write-Output ""
#rm -f "$Env:USERPROFILE/Downloads/id_${my_keytype}.$Env:USERNAME.pub"
Copy-Item -Path "$Env:USERPROFILE/.ssh/id_${my_keytype}.pub" -Destination "$Env:USERPROFILE/Downloads/id_${my_keytype}.$Env:USERNAME.pub"
& Get-Content "$Env:USERPROFILE/Downloads/id_${my_keytype}.$Env:USERNAME.pub"
Write-Output ""
