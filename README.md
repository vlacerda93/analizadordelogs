# 🦡 Fuinha Network & Hardware Monitor (v4.1)

**Monitor de tráfego de rede, hardware (CPU, Temperatura °C e RAM) e analisador de logs em tempo real.**
O Fuinha traduz os pacotes de dados da sua rede, mapeia quais aplicativos (Brave, Discord, IDE, etc.) estão consumindo banda, acompanha **CPU %, temperatura da CPU em °C e uso de RAM** em tempo real e oferece um **Modo Mini** flutuante sempre visível.

### Novidades da v4.1
- **Monitoramento de Hardware em tempo real:** cards de **CPU %**, **Temperatura da CPU (°C)** (com cor dinâmica por faixa térmica via `k10temp`/`coretemp`/`acpitz`) e **RAM (GiB e %)**.
- **📌 Modo Mini (HUD flutuante):** com 1 clique, encolhe o painel para uma barrinha compacta sempre no topo (`🌡️ °C | ⚡ % | 🧠 RAM | ⬇️ Mbps`) e atualiza também o tooltip do ícone na bandeja.
- **Compatibilidade Linux / Fedora + Python 3.15:** correção de `locale.getlocale()`, callbacks *thread-safe* na bandeja (`pystray`) e execução isolada em `.venv` pelo `run_fuinha.sh`.

---

## 📦 Pacotes e Pré-requisitos (Leve e Enxuto)

O Fuinha é extremamente leve e requer apenas **4 pacotes Python** para funcionar:
- **`psutil`**: Captura de métricas de rede e PIDs de processos.
- **`customtkinter`**: Interface gráfica moderna e responsiva em Dark Mode.
- **`pystray`**: Suporte à bandeja do sistema (System Tray).
- **`Pillow`**: Renderização do ícone oficial do Texugo do Mel.

> **Requisito do Sistema:** Python 3.10+ instalado no Windows ou Linux. *(No Windows, recomendado executar com permissões de Administrador para mapear todos os PIDs).*

---

## 🚀 Como Instalar e Rodar no Windows

### 1. Rodar Direto (1 Clique)
Dê um duplo clique no arquivo **`run_fuinha.bat`**. O script instala os 4 pacotes automaticamente e inicia o programa.

### 2. Gerar Executável (`.exe`) e Atalho no Menu Iniciar
Dê um duplo clique no arquivo **`build_installer.bat`**.
- Compila o aplicativo standalone **`dist/Fuinha.exe`** (funciona sem precisar de Python).
- Adiciona o atalho oficial com o ícone do Texugo do Mel no **Menu Iniciar do Windows** e na **Área de Trabalho**.
- Após a instalação, basta abrir o Menu Iniciar e digitar **`Fuinha`**.

### 3. Desinstalar Atalhos do Windows
Dê um duplo clique em **`uninstall_fuinha.bat`** para remover todos os atalhos criados.

---

## 🐧 Como Rodar no Linux (Fedora / Ubuntu / Debian)

O script cria e ativa automaticamente uma `.venv` isolada com as dependências necessárias:

```bash
chmod +x run_fuinha.sh
./run_fuinha.sh
```

---

## 🔧 Execução Manual via Terminal

```bash
pip install -r requirements.txt
python ver3.0/main.py
```

---
*Developed by Fuinha Team - Translating your internet for you.*
