$mockCode = @"
using System;
using System.IO;
using System.Net;

public class MockWebRequestCreate : IWebRequestCreate {
    public WebRequest Create(Uri uri) {
        return new MockWebRequest();
    }
}

public class MockWebRequest : WebRequest {
    public override WebResponse GetResponse() {
        return new MockWebResponse();
    }
}

public class MockWebResponse : WebResponse {
    public override long ContentLength { get { return 100; } }
    public override Stream GetResponseStream() {
        byte[] data = new byte[100];
        for (int i = 0; i < 100; i++) data[i] = (byte)i;
        return new MemoryStream(data);
    }
}
"@

if (-not ("MockWebRequestCreate" -as [type])) {
    Add-Type -TypeDefinition $mockCode
}

Describe "Invoke-FastDownload" {
    function Read-Host { return '3' }
    . "$PSScriptRoot/install.ps1"

    It "should download the stream correctly using a mocked WebRequest" {
        $tempFile = [System.IO.Path]::GetTempFileName()

        [System.Net.WebRequest]::RegisterPrefix("mock", (New-Object MockWebRequestCreate))

        Invoke-FastDownload -Url "mock://test" -OutFile $tempFile

        $fileInfo = Get-Item $tempFile
        $fileInfo.Length | Should Be 100

        Remove-Item $tempFile -Force
    }
}
