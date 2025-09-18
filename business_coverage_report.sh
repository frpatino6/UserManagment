#!/bin/bash

echo "=== REPORTE DE COBERTURA DE LÓGICA DE NEGOCIO ==="
echo ""

echo "🎯 CASOS DE USO (Use Cases):"
echo "----------------------------------------"

# Casos de uso principales
use_cases=("create_user.dart" "update_user.dart" "delete_user.dart" "get_users.dart")

total_use_case_lines=0
total_use_case_hit=0

for use_case in "${use_cases[@]}"; do
    echo ""
    echo "📋 $use_case"
    
    # Buscar el archivo en el reporte de cobertura
    while IFS= read -r line; do
        if [[ $line == SF:* && $line == *$use_case ]]; then
            echo "   Archivo encontrado"
        elif [[ $line == LF:* && $use_case == *"${use_case}"* ]]; then
            lines=$(echo "$line" | sed 's/LF://')
            total_use_case_lines=$((total_use_case_lines + lines))
            echo "   Líneas totales: $lines"
        elif [[ $line == LH:* && $use_case == *"${use_case}"* ]]; then
            hit=$(echo "$line" | sed 's/LH://')
            total_use_case_hit=$((total_use_case_hit + hit))
            if [[ $lines -gt 0 ]]; then
                percentage=$((hit * 100 / lines))
                echo "   ✅ Cobertura: $hit/$lines ($percentage%)"
            fi
        fi
    done < coverage/lcov.info
done

echo ""
echo "🧩 ENTIDADES (Entities):"
echo "----------------------------------------"

# Entidades principales
entities=("user.dart" "address.dart")

total_entity_lines=0
total_entity_hit=0

for entity in "${entities[@]}"; do
    echo ""
    echo "📦 $entity"
    
    while IFS= read -r line; do
        if [[ $line == SF:* && $line == *$entity ]]; then
            echo "   Archivo encontrado"
        elif [[ $line == LF:* && $entity == *"${entity}"* ]]; then
            lines=$(echo "$line" | sed 's/LF://')
            total_entity_lines=$((total_entity_lines + lines))
            echo "   Líneas totales: $lines"
        elif [[ $line == LH:* && $entity == *"${entity}"* ]]; then
            hit=$(echo "$line" | sed 's/LH://')
            total_entity_hit=$((total_entity_hit + hit))
            if [[ $lines -gt 0 ]]; then
                percentage=$((hit * 100 / lines))
                echo "   ✅ Cobertura: $hit/$lines ($percentage%)"
            fi
        fi
    done < coverage/lcov.info
done

echo ""
echo "🎨 WIDGETS:"
echo "----------------------------------------"

# Widgets principales
widgets=("user_header.dart" "user_card.dart")

total_widget_lines=0
total_widget_hit=0

for widget in "${widgets[@]}"; do
    echo ""
    echo "🎭 $widget"
    
    while IFS= read -r line; do
        if [[ $line == SF:* && $line == *$widget ]]; then
            echo "   Archivo encontrado"
        elif [[ $line == LF:* && $widget == *"${widget}"* ]]; then
            lines=$(echo "$line" | sed 's/LF://')
            total_widget_lines=$((total_widget_lines + lines))
            echo "   Líneas totales: $lines"
        elif [[ $line == LH:* && $widget == *"${widget}"* ]]; then
            hit=$(echo "$line" | sed 's/LH://')
            total_widget_hit=$((total_widget_hit + hit))
            if [[ $lines -gt 0 ]]; then
                percentage=$((hit * 100 / lines))
                echo "   ✅ Cobertura: $hit/$lines ($percentage%)"
            fi
        fi
    done < coverage/lcov.info
done

echo ""
echo "========================================"
echo "📊 RESUMEN DE LÓGICA DE NEGOCIO:"
echo "----------------------------------------"

business_lines=$((total_use_case_lines + total_entity_lines + total_widget_lines))
business_hit=$((total_use_case_hit + total_entity_hit + total_widget_hit))

if [[ $business_lines -gt 0 ]]; then
    business_percentage=$((business_hit * 100 / business_lines))
    echo "Casos de uso: $total_use_case_hit/$total_use_case_lines líneas"
    echo "Entidades: $total_entity_hit/$total_entity_lines líneas"
    echo "Widgets: $total_widget_hit/$total_widget_lines líneas"
    echo ""
    echo "🎯 COBERTURA DE LÓGICA DE NEGOCIO: $business_hit/$business_lines ($business_percentage%)"
    
    if [[ $business_percentage -ge 90 ]]; then
        echo "🏆 ¡EXCELENTE! Lógica de negocio bien cubierta"
    elif [[ $business_percentage -ge 70 ]]; then
        echo "✅ BUENO: Cobertura sólida de lógica de negocio"
    elif [[ $business_percentage -ge 50 ]]; then
        echo "⚠️  MODERADO: Mejorar cobertura de lógica de negocio"
    else
        echo "❌ BAJO: Necesita más tests para lógica de negocio"
    fi
fi

echo ""
echo "💡 COMANDOS ÚTILES:"
echo "   flutter test --coverage                    # Generar cobertura"
echo "   ./coverage_report.sh                       # Reporte general"
echo "   ./business_coverage_report.sh              # Reporte de lógica de negocio"
