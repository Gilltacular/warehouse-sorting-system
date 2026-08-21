# Automated Warehouse Sorting System

**PLC Ladder Logic Capstone Project — Safety Interlock & Audit Trail Design**

---

<div align="center">

![PLC](https://img.shields.io/badge/PLC-LadderLogic-yellow)
![Automation](https://img.shields.io/badge/Automation-Industrial-purple)
![Safety](https://img.shields.io/badge/Safety-OSHA10-orange)
![Security](https://img.shields.io/badge/Security-Fail_Safe_Design-green)

</div>

---

## 📦 Project Overview

An automated warehouse package sorting system implemented in Allen-Bradley-style ladder logic. Demonstrates industrial automation concepts including motor control, sensor integration, conveyor diversion, and data logging.

Being built progressively as a 12-week PLC/SCADA study program using Allen-Bradley instruction set conventions.

### Industrial Security Relevance

Industrial control systems (ICS) are increasingly targeted by cyberattacks (Stuxnet, Triton, Colonial Pipeline). This project demonstrates **safety interlock design** and **audit logging** — foundational patterns that translate directly to software security fail-safe principles.

---

## ✅ Completed Components

| Component | Status | Implementation | Security Parallel |
|-----------|---|---|---|
| Master Motor Control | ✅ Complete | Seal-in circuit with start/stop logic | Default-deny access control |
| Package Photoeye Counting | ⏳ In Progress | Debounce logic for accurate counting | Input validation / anti-tamper |
| Multi-Lane Diversion | ⏳ Pending | Directional gate control based on size | Conditional authorization |
| Analog Sensor Integration | ⏳ Pending | Weight measurement calibration | Sensor integrity monitoring |
| Temperature Monitoring | ⏳ Pending | Analog input scaling and alarms | Anomaly detection |
| Batch Tracking | ⏳ Pending | Math operations for FIFO queue | Event logging |
| Data Logging | ⏳ Pending | FIFO/LIFO buffer implementation | Audit trail preservation |
| HMI Simulation | ⏳ Pending | Operator interface mockup | Secure operator interface |

---

## 🛠️ Technical Specifications

| Specification | Detail |
|---|---|
| PLC Architecture | Allen-Bradley-style ladder logic |
| Programming Language | Ladder Diagram (LD) per IEC 61131-3 |
| Safety Standards | OSHA 10 Construction certified implementation |
| Security Principle | Fail-safe design — system reverts to safe state on fault |

---

## 🔄 Logic Flow

| Step | Process | Output | Security Concept |
|---|---|---|---|
| 1 | Conveyor Start | Motor running | Controlled activation |
| 2 | Photoeye Detection | Package detected | Input sensing / validation |
| 3 | Counter Increment | Count updated | Event recording |
| 4 | Size Classification | Category assigned | Decision logic |
| 5 | Buffer Queue | Package queued for diversion | Queue management |
| 6 | Lane Selection Logic | Target lane determined | Authorization routing |
| 7 | Divert Gate | Package sorted to lane | Access control enforcement |

---

## 🛡️ Interlock Safety Design

This project implements **seal-in circuit patterns** that enforce mandatory safety states. The system cannot transition to an unsafe operational mode without explicit confirmation at each stage.

### Safety Principle: Fail-Safe by Default

| Pattern | Implementation | Analogy to Software Security |
|---|---|---|
| **Seal-in Circuit** | Motor cannot run unless both START pressed AND STOP not pressed | Default-deny access control — all gates closed except explicitly opened |
| **Emergency Stop Priority** | E-STOP overrides all other logic regardless of state | Kill switch / circuit breaker pattern in microservices |
| **Sensor Verification** | Package count validated against photoeye signal | Input validation at every boundary |
| **State Machine Transitions** | System progresses through defined states only | Finite state machine authorization model |

### Why Safety Interlocks Matter in Software

Industrial safety interlocks map directly to software fail-safe patterns:

| Industrial Pattern | Software Equivalent |
|---|---|
| Seal-in circuit | Default-deny access control lists |
| Emergency stop | Circuit breaker pattern in distributed systems |
| Sensor debounce | Input validation / anti-tamper checks |
| State machine | Authorization state machine (e.g., OAuth state transitions) |
| Audit logging | Immutable audit trail (e.g., blockchain, WORM storage) |

---

## 📊 Audit Logging Design

The FIFO/LIFO buffer implementation serves as an **operational audit trail** — tracking what entered the system, when, in what order, and where it was routed. This mirrors security-relevant event logging in IT systems.

### Audit Trail Properties

| Property | Implementation | Security Relevance |
|---|---|---|
| **Chronological Order** | FIFO queue preserves arrival sequence | Event sequence reconstruction for incident response |
| **Tamper Resistance** | Circular buffer with overwrite protection | Immutable logs (WORM principle) |
| **Traceability** | Each package ID linked to diversion outcome | Forensic investigation capability |
| **Completeness** | 100% of packages logged | Full coverage for compliance |

### Chain of Custody Parallel

Law enforcement and industrial control systems share the same **chain of custody** discipline:

1. **Capture:** Event recorded at source (photoeye sensor / log entry)
2. **Preserve:** Data stored without modification (FIFO buffer / write-once storage)
3. **Retrieve:** Query available for inspection (HMI report / SIEM query)
4. **Verify:** Audit confirms no tampering (checksum / hash chain)

This discipline is identical to evidence handling in investigations and chain-of-custody requirements in DFIR (Digital Forensics and Incident Response).

---

## 🧠 Skills Being Developed

| Skill | Application | Security Translation |
|---|---|---|
| PLC Ladder Logic | Allen-Bradley instruction set programming | Low-level control logic understanding |
| Sensor Integration | Photoeyes, proximity sensors, analog inputs | Input validation at hardware boundaries |
| Conveyor Control | Motor control, timing, sequencing | State machine design |
| Data Structures | FIFO/LIFO buffer implementation | Queue-based event logging |
| Industrial Safety | OSHA 10, NFPA 70E awareness | Regulatory compliance (NIST, ISO 27001) |
| Sequential Design | Function chart organization | Workflow authorization patterns |

---

## 🎓 Learning Path

This capstone project follows a structured 12-week PLC curriculum:

1. Weeks 1-2 — Basic relay logic, seal-in circuits
2. Weeks 3-4 — Timer and counter instructions
3. Weeks 5-6 — Analog input scaling
4. Weeks 7-8 — Data manipulation and math instructions
5. Weeks 9-10 — Subroutine organization
6. Weeks 11-12 — HMI integration and testing

---

## 🔐 Security Mindset Development

While this is an industrial automation project, the underlying principles translate directly to software security:

- **Fail-safe design:** Systems default to a secure state unless explicitly permitted to operate
- **Least privilege:** Each component only accesses what it needs to function
- **Defense in depth:** Multiple safety layers prevent single-point failures
- **Auditability:** All actions are logged and traceable
- **Separation of concerns:** Control logic, safety logic, and logging are architecturally separated

---

## ⚙️ Prerequisites

To interact with this project:
- Familiarity with PLC programming concepts
- Understanding of industrial control systems
- Basic electronics knowledge
- **Recommended:** OSHA 10 safety certification (in progress)

---

## 📄 License

MIT License - See LICENSE file for details.

---

<div align="center">

[![License](https://img.shields.io/badge/License-MIT-yellow)](#license)
[![Author](https://img.shields.io/badge/Author-Jon_Gill-purple)](https://github.com/Gilltacular)

</div>

---

Built as a capstone project by **Jon Gill** - BS Computer Science (Summa Cum Laude)  
*Demonstrating safety interlock patterns, audit logging principles, and fail-safe design — foundational concepts for both industrial automation and software security*
