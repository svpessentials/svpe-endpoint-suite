/* SVPE Sentinel-AI Combined YARA Ruleset
   ruleset_version = 2026.12.09
   rule_count      = 13
   updated         = 2026-12-09
   served_from     = https://ep.svpessentials.in/api/rules.yar
*/

rule EICAR_Standard_Test_Signature {
    meta:
        description = "Detects standard EICAR antivirus test string"
        severity = "CRITICAL"
        author = "SVPE Security Team"
    strings:
        $eicar = "X5O!P%@AP[4\\PZX54(P^)7CC)7}$EICAR-STANDARD-ANTIVIRUS-TEST-FILE!$H+H*"
    condition:
        $eicar
}

rule Ransomware_ShadowCopy_Deletion {
    meta:
        description = "Detects scripts or commands attempting Volume Shadow Copy or recovery deletion"
        severity = "HIGH"
    strings:
        $s1 = "vssadmin delete shadows" ascii wide nocase
        $s2 = "wbadmin delete catalog" ascii wide nocase
        $s3 = "bcdedit /set {default} recoveryenabled no" ascii wide nocase
        $s4 = "wbadmin delete systemstatebackup" ascii wide nocase
        $s5 = "wmic shadowcopy delete" ascii wide nocase
    condition:
        any of them
}

rule Suspicious_Encoded_PowerShell {
    meta:
        description = "Detects obfuscated PowerShell execution flags and download cradles"
        severity = "HIGH"
    strings:
        $ps1 = "powershell -enc" ascii wide nocase
        $ps2 = "Invoke-Expression (New-Object Net.WebClient)" ascii wide nocase
        $ps3 = "DownloadString" ascii wide nocase
        $ps4 = "Net.WebClient" ascii wide nocase
        $ps5 = "-EncodedCommand" ascii wide nocase
        $ps6 = "Bypass -WindowStyle Hidden" ascii wide nocase
    condition:
        any of ($ps1, $ps2) or 2 of ($ps3, $ps4, $ps5, $ps6)
}

rule SVPE_Suspicious_Downloader_Pattern {
    meta:
        description = "Detects download or living-off-the-land strings"
        severity = "HIGH"
    strings:
        $d1 = "DownloadString(" ascii wide nocase
        $d2 = "CertUtil -urlcache" ascii wide nocase
    condition:
        any of them
}

rule Suspicious_Script_Keywords {
    meta:
        description = "Detects dangerous system commands"
        severity = "HIGH"
    strings:
        $cmd1 = "powershell -ExecutionPolicy Bypass" ascii wide nocase
        $cmd2 = "vssadmin delete shadows" ascii wide nocase
        $cmd3 = "mimikatz" ascii wide nocase
    condition:
        any of them
}

rule Ransomware_Note_Keywords {
    meta:
        description = "Detects dropped ransomware ransom notes"
        severity = "HIGH"
    strings:
        $r1 = "YOUR FILES HAVE BEEN ENCRYPTED" nocase
        $r2 = "DECRYPT_FILES" nocase
        $r3 = "BITCOIN" nocase
        $r4 = "TOR BROWSER" nocase
    condition:
        2 of ($r*)
}

rule Advanced_Trojan_Shellcode_Patterns {
    meta:
        description = "Detects common shellcode execution APIs and memory injection signatures"
        severity = "HIGH"
    strings:
        $shell1 = "VirtualAllocEx" ascii wide
        $shell2 = "WriteProcessMemory" ascii wide
        $shell3 = "CreateRemoteThread" ascii wide
        $shell4 = "NtAllocateVirtualMemory" ascii wide
    condition:
        3 of ($shell*)
}

rule Packed_Obfuscated_Executable_Header {
    meta:
        description = "Detects common packers and runtime obfuscators used to evade signature scanners"
        severity = "MEDIUM"
    strings:
        $upx0 = "UPX0"
        $upx1 = "UPX1"
        $themida = "Themida" nocase
        $vmprotect = "VMProtect" nocase
    condition:
        any of them
}

rule Ransomware_WannaCry_Artifacts {
    meta:
        description = "Detects WannaCry/WannaCryptor ransomware artifacts and decryptor drops"
        severity = "CRITICAL"
        author = "SVPE Security Team"
    strings:
        $wncry = ".WNCRY" ascii wide nocase
        $wnadecryptor = "@WanaDecryptor@" ascii wide nocase
        $taskdl = "taskdl.exe" ascii wide nocase
        $taskse = "taskse.exe" ascii wide nocase
    condition:
        any of them
}

rule Credential_Dumping_Mimikatz_Commands {
    meta:
        description = "Detects Mimikatz-style credential dumping commands"
        severity = "CRITICAL"
        author = "SVPE Security Team"
    strings:
        $m1 = "sekurlsa::logonpasswords" ascii wide nocase
        $m2 = "lsadump::sam" ascii wide nocase
        $m3 = "sekurlsa::wdigest" ascii wide nocase
        $m4 = "privilege::debug" ascii wide nocase
    condition:
        2 of them
}

rule AMSI_Bypass_PowerShell {
    meta:
        description = "Detects known PowerShell AMSI bypass primitives"
        severity = "HIGH"
        author = "SVPE Security Team"
    strings:
        $a1 = "System.Management.Automation.AmsiUtils" ascii wide nocase
        $a2 = "amsiInitFailed" ascii wide nocase
    condition:
        any of them
}

rule CoinMiner_Stratum_Protocol {
    meta:
        description = "Detects cryptocurrency miner pool protocol strings"
        severity = "HIGH"
        author = "SVPE Security Team"
    strings:
        $c1 = "stratum+tcp://" ascii wide nocase
        $c2 = "stratum+ssl://" ascii wide nocase
    condition:
        any of them
}

rule Webshell_PHP_Eval_Injection {
    meta:
        description = "Detects PHP webshell eval/assert request injection patterns"
        severity = "CRITICAL"
        author = "SVPE Security Team"
    strings:
        $w1 = "eval($_POST[" ascii nocase
        $w2 = "eval($_REQUEST[" ascii nocase
        $w3 = "assert($_POST[" ascii nocase
    condition:
        any of them
}
