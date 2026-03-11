#!/bin/bash
# Script de pruebas para verificar que la clase compila correctamente

echo "Iniciando pruebas de compilación con XeLaTeX..."

FAIL=0

echo "=================================================="
echo "Compilando examples/demo.tex"
cd examples
xelatex -interaction=nonstopmode demo.tex > demo_log.txt 2>&1
if [ -f "demo.pdf" ]; then
    echo "✅ examples/demo.tex compiló exitosamente."
else
    echo "❌ Falló la compilación de examples/demo.tex."
    FAIL=1
fi
cd ..

echo "=================================================="
echo "Compilando templates/main.tex"
cd templates
xelatex -interaction=nonstopmode main.tex > main_log.txt 2>&1
if [ -f "main.pdf" ]; then
    echo "✅ templates/main.tex compiló exitosamente."
else
    echo "❌ Falló la compilación de templates/main.tex."
    FAIL=1
fi
cd ..

echo "=================================================="
echo "Compilando docs/manual.tex"
cd docs
xelatex -interaction=nonstopmode manual.tex > manual_log.txt 2>&1
if [ -f "manual.pdf" ]; then
    echo "✅ docs/manual.tex compiló exitosamente."
else
    echo "❌ Falló la compilación de docs/manual.tex."
    FAIL=1
fi
cd ..

echo "=================================================="
if [ $FAIL -eq 0 ]; then
    echo "🎉 Todas las pruebas pasaron exitosamente."
else
    echo "⚠️ Algunas pruebas fallaron. Revisa los logs."
fi
