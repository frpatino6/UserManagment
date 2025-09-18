#!/bin/bash

echo "=== REPORTE DE COBERTURA DE TESTS ==="
echo ""

# Extraer información de cobertura por archivo
echo "📊 COBERTURA POR ARCHIVO:"
echo "----------------------------------------"

total_lines=0
total_hit=0

while IFS= read -r line; do
    if [[ $line == SF:* ]]; then
        file=$(echo "$line" | sed 's/SF://')
        echo ""
        echo "📁 $(basename "$file")"
    elif [[ $line == LF:* ]]; then
        lines=$(echo "$line" | sed 's/LF://')
        total_lines=$((total_lines + lines))
    elif [[ $line == LH:* ]]; then
        hit=$(echo "$line" | sed 's/LH://')
        total_hit=$((total_hit + hit))
        if [[ $lines -gt 0 ]]; then
            percentage=$((hit * 100 / lines))
            echo "   Líneas: $hit/$lines ($percentage%)"
        else
            echo "   Líneas: $hit/$lines (0%)"
        fi
    fi
done < coverage/lcov.info

echo ""
echo "========================================"
echo "📈 RESUMEN GENERAL:"
echo "----------------------------------------"

if [[ $total_lines -gt 0 ]]; then
    total_percentage=$((total_hit * 100 / total_lines))
    echo "Total de líneas: $total_hit/$total_lines"
    echo "Cobertura total: $total_percentage%"
    
    if [[ $total_percentage -ge 90 ]]; then
        echo "🎉 ¡Excelente cobertura!"
    elif [[ $total_percentage -ge 70 ]]; then
        echo "✅ Buena cobertura"
    elif [[ $total_percentage -ge 50 ]]; then
        echo "⚠️  Cobertura moderada"
    else
        echo "❌ Cobertura baja"
    fi
else
    echo "No se encontraron datos de cobertura"
fi

echo ""
echo "💡 Para ver detalles completos:"
echo "   cat coverage/lcov.info"
echo ""
echo "💡 Para generar reporte HTML (requiere lcov):"
echo "   genhtml coverage/lcov.info -o coverage/html"
