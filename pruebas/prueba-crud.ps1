# =====================================================================
#  prueba-crud.ps1 - CDGM Futsal (modulos 5 a 8)
#  Recorre el CRUD completo de Equipos, Jugadores, Inscripciones y Pagos
#  contra la API, prueba validaciones y permisos por rol, y al final
#  elimina los registros de prueba que creo.
#
#  Uso (PowerShell):
#    .\pruebas\prueba-crud.ps1                                   (local)
#    .\pruebas\prueba-crud.ps1 -Base https://xxxx.trycloudflare.com/cdgm-futsal-modulos-5-8
# =====================================================================
param([string]$Base = 'http://localhost:8080/cdgm-futsal-modulos-5-8')
$ErrorActionPreference = 'Stop'

function Invoke-Api($ses, $metodo, $ruta, $cuerpo) {
    $p = @{ Uri = "$Base$ruta"; Method = $metodo; WebSession = $ses; UseBasicParsing = $true; Headers = @{ Accept = 'application/json' } }
    if ($cuerpo) { $p.Body = [Text.Encoding]::UTF8.GetBytes(($cuerpo | ConvertTo-Json -Compress)); $p.ContentType = 'application/json; charset=utf-8' }
    try { $r = Invoke-WebRequest @p; $code = [int]$r.StatusCode; $txt = $r.Content }
    catch { if (-not $_.Exception.Response) { throw }; $code = [int]$_.Exception.Response.StatusCode; $txt = $_.ErrorDetails.Message }
    $json = $txt | ConvertFrom-Json
    "{0,-7} {1,-28} -> {2}  {3}" -f $metodo, $ruta, $code, $json.mensaje | Write-Host
    return $json
}
function New-Sesion($correo, $rol) {
    $ses = New-Object Microsoft.PowerShell.Commands.WebRequestSession
    Invoke-WebRequest "$Base/login" -WebSession $ses -UseBasicParsing | Out-Null
    $r = Invoke-WebRequest "$Base/login" -Method Post -WebSession $ses -UseBasicParsing -MaximumRedirection 0 -ErrorAction SilentlyContinue `
        -Body @{ email = $correo; password = 'Futsal2026*'; rol = $rol }
    Write-Host "LOGIN   $correo ($rol) -> $($r.StatusCode) $($r.Headers.Location)"
    return $ses
}

$doc = '9' + (Get-Random -Minimum 100000000 -Maximum 999999999)
$hoy = (Get-Date).ToString('yyyy-MM-dd')
$adm = New-Sesion 'carlos@correo.com' 'ADMINISTRADOR'

Write-Host "`n== Modulo 5: Equipos"
$eq = @{ nomEquipo = "PRUEBA CRUD $doc"; categoria = 'A'; colorUniforme = 'Verde'; estadoEquipo = 'Activo' }
$idEq = (Invoke-Api $adm POST '/api/equipos' $eq).datos.idEquipo
Invoke-Api $adm GET "/api/equipos/$idEq" | Out-Null
$eq.colorUniforme = 'Azul'; Invoke-Api $adm PUT "/api/equipos/$idEq" $eq | Out-Null
$v = (Invoke-Api $adm GET "/api/equipos/$idEq").datos; Write-Host "        color tras editar: $($v.colorUniforme)"

Write-Host "`n== Modulo 6: Jugadores"
$ju = @{ nomJugador = 'Jugador Prueba'; documento = $doc; idEquipo = $idEq; posicion = 'Portero'; dorsal = 1; estadoJugador = 'Activo' }
$idJu = (Invoke-Api $adm POST '/api/jugadores' $ju).datos.idJugador
$ju2 = $ju.Clone(); $ju2.documento = "8$doc".Substring(0,10)
Invoke-Api $adm POST '/api/jugadores' $ju2 | Out-Null                                   # dorsal repetido en el equipo -> 409
$ju.dorsal = 10; Invoke-Api $adm PUT "/api/jugadores/$idJu" $ju | Out-Null
$v = (Invoke-Api $adm GET "/api/jugadores/$idJu").datos; Write-Host "        dorsal tras editar: $($v.dorsal)"

Write-Host "`n== Modulo 8: Inscripciones"
$ins = @{ idEquipo = $idEq; idTorneo = 2; fechaSolicitud = $hoy; montoInscripcion = 150000; estadoInscripcion = 'Pendiente' }
$idIns = (Invoke-Api $adm POST '/api/inscripciones' $ins).datos.idInscripcion
$ins.estadoInscripcion = 'Aprobada'; Invoke-Api $adm PUT "/api/inscripciones/$idIns" $ins | Out-Null
$v = (Invoke-Api $adm GET "/api/inscripciones/$idIns").datos; Write-Host "        estado tras aprobar: $($v.estadoInscripcion)"

Write-Host "`n== Modulo 7: Pagos"
$pa = @{ idInscripcion = $idIns; montoPago = 150000; metodoPago = 'Nequi'; compPago = "PRB-$doc"; fechaPago = $hoy; estadoPago = 'Pendiente' }
$idPa = (Invoke-Api $adm POST '/api/pagos' $pa).datos.idPago
$pa.estadoPago = 'Pagado'; Invoke-Api $adm PUT "/api/pagos/$idPa" $pa | Out-Null
$v = (Invoke-Api $adm GET "/api/pagos/$idPa").datos; Write-Host "        estado tras editar: $($v.estadoPago)"

Write-Host "`n== Validaciones y permisos"
Invoke-Api $adm POST '/api/equipos' @{ nomEquipo = '' } | Out-Null                      # 400 datos obligatorios
Invoke-Api $adm DELETE "/api/equipos/$idEq" | Out-Null                                  # 409 el equipo tiene una inscripcion
$del = New-Sesion 'maria@correo.com' 'DELEGADO'
Invoke-Api $del POST '/api/equipos' @{ nomEquipo = 'No deberia crearse' } | Out-Null     # 403 rol sin permiso
Invoke-Api $del GET '/api/equipos' | Out-Null                                           # 200 solo consulta

Write-Host "`n== Limpieza (DELETE)"
Invoke-Api $adm DELETE "/api/pagos/$idPa" | Out-Null
Invoke-Api $adm DELETE "/api/inscripciones/$idIns" | Out-Null
Invoke-Api $adm DELETE "/api/jugadores/$idJu" | Out-Null
Invoke-Api $adm DELETE "/api/equipos/$idEq" | Out-Null
Invoke-Api $adm GET "/api/equipos/$idEq" | Out-Null                                     # 404 ya no existe
