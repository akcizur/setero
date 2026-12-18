# StreamHub — Samsung Tizen 5

Modulární streamovací klient pro Samsung Smart TV (Tizen 5.0 / 5.5). Cílové zařízení: Samsung UE50RU7092 (Tizen 5.0).

## Funkce
- NASA Video Library přes veřejné API.
- PeerTube přes uživatelem zvolenou instanci.
- Vlastní M3U/M3U8 playlist.
- Samsung AVPlay jako primární přehrávač; HTML5 fallback.
- Základní TV dálkové ovládání a navigace mezi obrazovkami.
- Vzdálený JavaScript se nespouští; zdroje jsou omezeny na vestavěné adaptéry.
- Přehraj.to a Hellspy nejsou aktivní zdroje.

## Build
1. Nainstaluj Tizen Studio + Samsung TV Extension.
2. V Certificate Manageru vytvoř Samsung TV certificate profile.
3. V `config.xml` nahraď `YOUR_PACKAGE_ID` package ID z certifikátu.
4. Spusť `./tools/build-wgt.ps1 -CertificateProfile "MyCertificate"`.

```powershell
tizen package -t wgt -s MyCertificate -- .
```

Pro instalaci povol Developer Mode na TV, připoj ji v Device Manageru a spusť `sdb connect TV_IP:26101` a `tizen install -t TV_TARGET -n StreamHub.wgt`.

## Zdroje
- NASA se aktivuje automaticky.
- PeerTube: zadej HTTPS adresu instance v Nastavení.
- M3U: zadej URL playlistu, ke kterému máš oprávněný přístup.

Cílové servery musí povolit CORS. `<access origin="*">` CORS neobchází. Kodek, TLS a přehrávání ověř na fyzickém televizoru.

## Omezení
Toto je první základní commit aplikace, nikoli finální certifikovaný WGT. Reálnou kompatibilitu AVPlay, kodeků, titulků, TLS a síťového chování je nutné ověřit na TV. WGT není podepsán cizím certifikátem. Autostart po zapnutí TV není u běžné sideload aplikace garantován.

## Soukromí
Bez analytiky a telemetrie. StreamHub neobchází DRM ani přístupová omezení.
