@echo off
rem Build deploys in place (CMake links exes into bin\): back up the serving binary
rem as .bak-prev first; delete it after the regression passes
if exist bin\basalt.exe copy /y bin\basalt.exe bin\basalt.exe.bak-prev >nul
call "C:\platform\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars64.bat"
if errorlevel 1 (echo VCVARS_FAILED & exit /b 1)
cmake -S . -B build-asmzhang -G Ninja -DCMAKE_BUILD_TYPE=Release -DBASALT_MODELS=qwen4exp -DCMAKE_CUDA_ARCHITECTURES=120
if errorlevel 1 (echo CMAKE_FAILED & exit /b 1)
cmake --build build-asmzhang -j 12
if errorlevel 1 (echo BUILD_FAILED & exit /b 1)
echo BUILD_OK
