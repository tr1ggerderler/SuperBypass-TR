@ECHO OFF
PUSHD "%~dp0"
set _arch=x86
IF "%PROCESSOR_ARCHITECTURE%"=="AMD64" (set _arch=x86_64)
IF DEFINED PROCESSOR_ARCHITEW6432 (set _arch=x86_64)

echo [SuperBypass-TR Hizmet Kuruluyor...]
echo Bu islemden sonra bilgisayariniz her acildiginda Discord/Roblox engeliniz kaldirilacak.
echo Hicbir ayar degistirmenize gerek kalmayacak.
echo.
echo Lutfen bu dosyayi Yonetici Olarak calistirdiginizdan emin olun.
pause

REM Onceki servisleri temizle
sc stop "SuperBypassTR" >nul 2>&1
sc delete "SuperBypassTR" >nul 2>&1
taskkill /f /im superbypass.exe >nul 2>&1
taskkill /f /im goodbyedpi.exe >nul 2>&1

REM Yeni servisi kur (Blacklist ile sadece Discord/Roblox icin -5 ayari + -q ile QUIC engelleme)
sc create "SuperBypassTR" binPath= "\"%CD%\%_arch%\superbypass.exe\" -5 -q --blacklist \"%CD%\blacklist.txt\" --dns-addr 77.88.8.8 --dns-port 1253" start= "auto"
sc description "SuperBypassTR" "Turkiye icin ozel ayarlanmis, sadece Secili Sitelerin (Discord/Roblox) trafiğini işleyen engel atlatma hizmeti."

REM Servisi baslat
sc start "SuperBypassTR"

echo.
echo Hizmet basariyla kuruldu ve baslatildi!
echo Artik bu DOS ekranini kapatabilirsiniz.
pause
POPD
