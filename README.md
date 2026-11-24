<div align="center">

# Plataforma Inteligente Web Dashboard

[![Flutter](https://img.shields.io/badge/Flutter-Web-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.7%2B-0175C2?logo=dart&logoColor=white)](https://dart.dev)
[![OpenStreetMap](https://img.shields.io/badge/Map-OpenStreetMap-7EBC6F?logo=openstreetmap&logoColor=white)](https://www.openstreetmap.org/)
[![WebSocket](https://img.shields.io/badge/WebSocket-Real--Time-010101)](https://pub.dev/packages/web_socket_channel)
[![License](https://img.shields.io/badge/License-MIT-green)](LICENSE)

Real-time web monitoring and dispatch console for emergency regulation centers (CRU / TARM), featuring interactive fleet geospatial mapping and AI vehicle health tracking.

</div>

## Table of Contents

- [About](#about)
- [Features](#features)
- [Built With](#built-with)
- [Getting Started](#getting-started)
- [Project Structure](#project-structure)
- [Team](#team)
- [License](#license)

## About

**Plataforma Inteligente Web Dashboard** is the command and control web portal created as an academic capstone project (TCC) for emergency regulation teams (CRU - Central de Regulação de Urgências / TARM).

> **Academic Disclaimer:** This project is an academic prototype inspired by Brazilian public emergency regulation workflows (SAMU 192 / CRU) and has no official affiliation with SAMU or the Brazilian Ministry of Health.

Developed with Flutter Web, the dashboard provides a unified view of active municipal emergencies, incoming 192 call queues, and available response units. Dispatchers can visualize operational ambulances on an interactive OpenStreetMap, monitor vehicle mechanical health in real time using scores predicted by the AI microservice, and assign units to emergencies via live WebSocket connections.

## Features

- **Interactive Fleet Geospatial Map:** Live mapping of ambulances, incidents, and hospitals rendered using OpenStreetMap tiles with `flutter_map` and `latlong2`.
- **Real-Time Unit Status Tracking:** Instant visual indicators for unit state (Available, Dispatched, On Scene, In Transit to Hospital, In Maintenance).
- **AI Vehicle Health Index:** Live breakdown probability warnings per ambulance to prevent dispatching compromised units on high-priority emergencies.
- **Incident Dispatch Console:** Quick intake for new calls, triage classification, and single-click ambulance assignment.
- **WebSocket Synchronization:** Low-latency bidirectional event stream with backend services for zero-refresh updates.
- **Custom Design System:** Tailored UI with Inter typography, high-contrast status badges, and responsive layouts.

## Built With

- **Flutter Web & Dart 3.7+**
- **flutter_map & latlong2** for interactive OpenStreetMap rendering
- **web_socket_channel** for real-time WebSocket communication
- **flutter_secure_storage** for secure JWT session tokens
- **provider** for reactive application state management
- **Inter Typography Design System**

## Getting Started

### Requirements

- Flutter SDK 3.7 or later
- Google Chrome (or modern desktop browser)

### Installation & Run

```bash
git clone https://github.com/hyauss/PlataformaInteligenteWebService.git
cd PlataformaInteligenteWebService/plataforma_inteligente_webservice
flutter pub get
flutter run -d chrome
```

The web dashboard will compile and launch in your browser. By default, it connects to `http://localhost:8080` (backend) and `http://localhost:5001` (AI service). You can override endpoints with `--dart-define`:

```bash
flutter run -d chrome \
  --dart-define=API_BASE_URL=https://your-backend-host \
  --dart-define=AI_BASE_URL=https://your-ai-host
```

## Project Structure

```
plataforma_inteligente_webservice/
├── lib/
│   ├── DesingSystem/               Custom design system, reusable components, map widgets, Core API config & WebSocket services
│   ├── Features/                   Feature modules (Login, NovaEmergenciaTarm, EmergenciasAtivas, HistoricoEmergencias, MedicoReguladorEmergencias, RadioOperador, SelectedEmergency)
│   └── main.dart                   Flutter web entry point and routing table
├── test/                           Unit and widget tests
├── web/                            index.html, manifest.json, and web icons
└── pubspec.yaml                    Dependencies and asset declarations
```

## Team

<div align="center">
  <table>
    <tr>
      <td align="center" width="25%">
        <a href="https://github.com/hyauss"><img src="https://github.com/hyauss.png" width="90" alt="Vinicius Marques"/></a>
        <br/><sub><b>Vinicius Marques</b></sub><br/><br/>
        <a href="https://github.com/hyauss"><img src="https://skillicons.dev/icons?i=github" alt="GitHub"/></a>
        <a href="https://www.linkedin.com/in/vinicius-marques-966918274/"><img src="https://skillicons.dev/icons?i=linkedin" alt="LinkedIn"/></a>
      </td>
      <td align="center" width="25%">
        <a href="https://github.com/julia-petersen"><img src="https://github.com/julia-petersen.png" width="90" alt="Júlia Petersen"/></a>
        <br/><sub><b>Júlia Petersen</b></sub><br/><br/>
        <a href="https://github.com/julia-petersen"><img src="https://skillicons.dev/icons?i=github" alt="GitHub"/></a>
      </td>
      <td align="center" width="25%">
        <a href="https://github.com/RafaelMRos"><img src="https://github.com/RafaelMRos.png" width="90" alt="Rafael M. Ros"/></a>
        <br/><sub><b>Rafael M. Ros</b></sub><br/><br/>
        <a href="https://github.com/RafaelMRos"><img src="https://skillicons.dev/icons?i=github" alt="GitHub"/></a>
      </td>
      <td align="center" width="25%">
        <a href="https://github.com/gab080305"><img src="https://github.com/gab080305.png" width="90" alt="Gabriel Albertini"/></a>
        <br/><sub><b>Gabriel Albertini</b></sub><br/><br/>
        <a href="https://github.com/gab080305"><img src="https://skillicons.dev/icons?i=github" alt="GitHub"/></a>
      </td>
    </tr>
  </table>
</div>

## License

Released under the [MIT License](LICENSE). Copyright (c) 2026 Vinicius Marques, Júlia Petersen, Rafael M. Ros and Gabriel Albertini.
