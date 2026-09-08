#!/usr/bin/env python3
"""Build a proper OPC-conformant nupkg: [Content_Types].xml + _rels/.rels +
package/services/metadata/core-properties.psmdcp + nuspec + tools.
Mirror the 6.1.7 official package structure exactly, with our metadata."""
import zipfile, io, hashlib, uuid, datetime, re, os

SRC = "/tmp/tri-web-update/choco-packages/triangles"
OUT = "/tmp/tri-web-update/choco-packages/triangles.6.2.6.7.nupkg"

# 1. download official 6.1.7 and reuse its OPC scaffolding verbatim
import urllib.request
url = "https://community.chocolatey.org/api/v2/package/triangles/6.1.7"
req = urllib.request.Request(url, headers={"User-Agent": "tri-choco-build"})
with urllib.request.urlopen(req, timeout=60) as r:
    ref = zipfile.ZipFile(io.BytesIO(r.read()))

CT = ref.read("[Content_Types].xml")
RELS = ref.read("_rels/.rels")
psmdcp_name = "package/services/metadata/core-properties.psmdcp"
PSMDCP = ref.read(psmdcp_name)
# update the psmdcp: it contains the package id/version/created timestamps inside
# core properties. Replace identifiers where feasible; safest is to keep structure
# but bump version string if present.
psmdcp = PSMDCP.decode("utf-8")
psmdcp = psmdcp.replace(">6.1.7<", ">6.2.6.7<").replace(">6.1.7</", ">6.2.6.7</")
psmdcp = re.sub(r'(<cp:coreProperties[^>]*xmlns:cp="[^"]*")', r"\1", psmdcp)
PSMDCP_NEW = psmdcp.encode("utf-8")

# 2. write the nupkg: order matters little for choco, but keep OPC entries first
with zipfile.ZipFile(OUT, "w", zipfile.ZIP_DEFLATED) as z:
    z.writestr("[Content_Types].xml", CT)
    z.writestr("_rels/.rels", RELS)
    z.writestr(psmdcp_name, PSMDCP_NEW)
    z.write(os.path.join(SRC, "triangles.nuspec"), "triangles.nuspec")
    for f in ["chocolateyInstall.ps1", "chocolateyUninstall.ps1",
              "chocolateyBeforeModify.ps1", "nsis-wizard.png",
              "VERIFICATION.txt", "LICENSE.txt"]:
        z.write(os.path.join(SRC, "tools", f), f"tools/{f}")

# 3. verify
z = zipfile.ZipFile(OUT)
for i in z.infolist():
    print(f"  {i.filename}  ({i.file_size}b)")
n = z.read("triangles.nuspec").decode()
assert "<version>6.2.6.7</version>" in n
print("nuspec version OK; size:", os.path.getsize(OUT))
