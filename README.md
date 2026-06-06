# ArrakisNet 🌪️

**Aplicativo de Monitoramento e Alertas de Emergência**

> Antecipar riscos. Salvar vidas.

---

## 📱 Telas Implementadas

| # | Tela | Descrição |
|---|------|-----------|
| 01 | Splash Screen | Logo animado com grade de fundo |
| 02 | Onboarding | 3 slides com navegação por dots |
| 03 | Login | E-mail/senha + Google |
| 04 | Cadastro | Nome, e-mail, telefone, senha + termos |
| 05 | Home | Dashboard com nível de risco, clima e alertas ativos |
| 06 | Mapa de Risco | Mapa com zonas coloridas de risco |
| 07 | Alertas | Tabs Ativos / Histórico |
| 08 | Detalhe do Alerta | Info completa + recomendações |
| 09 | SOS | Botão pulsante de emergência |
| 10 | Confirmação SOS | Protocolo + timeline de status |
| 11 | Rotas Seguras | Mapa com rota + seletor de transporte |
| 12 | Abrigos | Lista de abrigos próximos |
| 13 | Painel Operacional | Dashboard para equipes de emergência |
| 14 | Perfil | Dados do usuário + configurações |

---

## 🚀 Como Rodar

### Pré-requisitos
- Flutter SDK >= 3.0.0
- Dart >= 3.0.0

### Instalação

```bash
# 1. Entre na pasta do projeto
cd arrakisnet

# 2. Instale as dependências
flutter pub get

# 3. Rode o app
flutter run
```

### Para gerar APK de debug

```bash
flutter build apk --debug
```

---

## 🎨 Design System

| Token | Valor |
|-------|-------|
| Background | `#0F0E0C` |
| Surface | `#1A1916` |
| Primary (laranja) | `#E8850A` |
| Risco Baixo | `#4CAF50` |
| Risco Moderado | `#FFEB3B` |
| Risco Alto | `#FF9800` |
| Risco Crítico | `#FF3D00` |
| Fonte | Inter (Google Fonts) |

---

## 📋 Requisitos Funcionais Implementados

- **RF01** ✅ Cadastro com nome, e-mail, telefone e senha
- **RF02** ✅ Login com e-mail/senha e botão Google
- **RF03** ✅ Link "Esqueceu sua senha?"
- **RF04** ✅ Exibição do nível de risco (Baixo/Moderado/Alto/Muito Alto)
- **RF05** ✅ Dados climáticos: temperatura, umidade, velocidade do vento
- **RF06** ✅ Alertas de tempestade, alagamento, onda de calor, deslizamento
- **RF07** ✅ Histórico de alertas (tab Histórico)
- **RF08** ✅ Detalhamento: tipo, data, horário, local, recomendações
- **RF09** ✅ Mapa visual com zonas verde/amarelo/laranja/vermelho
- **RF10** ✅ Localização exibida no perfil e SOS
- **RF11** ✅ UI de notificações (badge, toggle em perfil)
- **RF12** ✅ Botão SOS pulsante
- **RF13** ✅ Localização automática no SOS
- **RF14** ✅ Geração de protocolo #ARRK-2025-XXXX
- **RF15** ✅ Timeline de status do chamado (4 etapas)
- **RF16** ✅ Rota segura com mapa e tempo estimado
- **RF17** ✅ Navegação até abrigo
- **RF18** ✅ Lista de abrigos com nome, endereço, distância e disponibilidade
- **RF19** ✅ Painel operacional para equipes
- **RF20** ✅ SOS ativos, pessoas em risco, equipes em campo, ocorrências
- **RF21** ✅ Mapa de ocorrências com clusters
- **RF22** ✅ Dados do usuário no perfil
- **RF23** ✅ Toggle de notificações
- **RF24** ✅ Toggle de modo offline

---

## 🗂️ Estrutura do Projeto

```
lib/
├── main.dart
├── theme/
│   └── app_theme.dart         # Cores, fontes, tema dark
├── models/
│   └── models.dart            # AlertModel, ShelterModel, UserModel...
├── data/
│   └── mock_data.dart         # Dados mockados para simulação
├── widgets/
│   └── shared_widgets.dart    # Componentes reutilizáveis
└── screens/
    ├── splash_screen.dart
    ├── onboarding_screen.dart
    ├── login_screen.dart
    ├── register_screen.dart
    ├── home_screen.dart        # MainScreen (nav bottom)
    ├── home_screen_content.dart
    ├── risk_map_content.dart
    ├── alerts_content.dart
    ├── alert_detail_screen.dart
    ├── sos_screen.dart         # SOS + confirmação
    ├── safe_routes_screen.dart
    ├── shelters_screen.dart
    ├── operational_panel_content.dart
    └── profile_content.dart
```
# 📑 Documentação

## Apresentação (Pitch)

A apresentação completa do projeto pode ser acessada abaixo:

📄 [Abrir PDF do Pitch](docs/Global Solution - ArrakisNet.pdf)