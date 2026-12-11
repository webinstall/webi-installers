#!/usr/bin/env pwsh

# TODO: can we use some of this?
# https://github.com/PowerShell/openssh-portable/blob/latestw_all/contrib/win32/openssh/FixUserFilePermissions.ps1

# Version of this script; fn_version adds the leading "v".
$my_version = '1.6.0'

function fn_version {
    Write-Output "ssh-pubkey v$my_version"
    Write-Output 'Copyright (C) 2020+ AJ ONeal'
    Write-Output 'Licensed under any of MIT, MPL-2.0, or CC0-1.0 at your option'
}

function fn_usage {
    fn_version
    Write-Output ''
    Write-Output 'USAGE'
    Write-Output '    ssh-pubkey [flags]'
    Write-Output ''
    Write-Output '    Print your SSH public key, creating a keypair if needed,'
    Write-Output '    and copy it to your Downloads folder.'
    Write-Output ''
    Write-Output 'FLAGS'
    Write-Output '    -V        Print version and exit'
    Write-Output '    --help    Print this help and exit'
}

# Handle version/help before anything else; flags precede positional args.
# --version, version, and help are hidden aliases (undocumented).
if ($args.Count -gt 0) {
    if ($args[0] -in '-V', '--version', 'version') {
        fn_version
        exit 0
    }
    if ($args[0] -in 'help', '--help') {
        fn_usage
        exit 0
    }
}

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
