#!/bin/bash

# ====== COLORES ======
GREEN="\e[32m"
RED="\e[31m"
YELLOW="\e[33m"
BLUE="\e[34m"
MAGENTA="\e[35m"
CYAN="\e[36m"
RESET="\e[0m"

# ====== BANNER ======
banner() {
    clear
    echo -e "${CYAN}"
    echo "====================================="
    echo "      🚀 TERMUX WEB SERVER 🚀       "
    echo "====================================="
    echo -e "${RESET}"
}

# ====== INSTALACIÓN AUTOMÁTICA (solo 1 vez) ======
install_if_needed() {
    if ! command -v apachectl >/dev/null 2>&1 || ! command -v php >/dev/null 2>&1; then
        echo -e "${YELLOW}🔧 Instalando Apache y PHP...${RESET}"
        pkg upgrade -y
        pkg install -y apache2 php
        mkdir -p ~/www
        echo "<?php echo 'Servidor Termux funcionando 🚀'; ?>" > ~/www/index.php

        # Configurar ServerName automáticamente en httpd.conf
        sed -i 's|#ServerName www.example.com|ServerName localhost|' $PREFIX/etc/apache2/httpd.conf

        echo -e "${GREEN}✔ Instalación completada y configurada.${RESET}"
        sleep 2
    fi
}

# ====== FUNCIONES ======
start_server() {
    echo -e "${BLUE}▶ Iniciando servidor...${RESET}"
    apachectl start
    echo -e "${GREEN}✔ Servidor iniciado en http://localhost:8080${RESET}"
}

stop_server() {
    echo -e "${RED}⏹ Deteniendo servidor...${RESET}"
    apachectl stop
    echo -e "${GREEN}✔ Servidor detenido.${RESET}"
}

restart_server() {
    echo -e "${MAGENTA}🔄 Reiniciando servidor...${RESET}"
    apachectl restart
    echo -e "${GREEN}✔ Servidor reiniciado.${RESET}"
}

open_folder() {
    echo -e "${CYAN}📂 Tu carpeta de archivos está en:${RESET} ~/www"
    echo -e "${YELLOW}Puedes editar el archivo index.php con:${RESET}"
    echo -e "${GREEN}nano ~/www/index.php${RESET}"
}

# ====== MENÚ ======
menu() {
    while true; do
        banner
        echo -e "${YELLOW}Selecciona una opción:${RESET}"
        echo -e "${CYAN}1)${RESET} Iniciar servidor"
        echo -e "${CYAN}2)${RESET} Reiniciar servidor"
        echo -e "${CYAN}3)${RESET} Detener servidor"
        echo -e "${CYAN}4)${RESET} Ver carpeta del servidor"
        echo -e "${CYAN}5)${RESET} Salir"
        echo -ne "${MAGENTA}Opción: ${RESET}"
        read opt

        case $opt in
            1) start_server ;;
            2) restart_server ;;
            3) stop_server ;;
            4) open_folder ;;
            5) echo -e "${GREEN}¡Hasta luego!${RESET}"; exit 0 ;;
            *) echo -e "${RED}❌ Opción inválida.${RESET}"; sleep 1 ;;
        esac
        echo -e "${YELLOW}Presiona ENTER para continuar...${RESET}"
        read
    done
}

# ====== EJECUCIÓN ======
install_if_needed
menu
