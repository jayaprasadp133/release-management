# Automated Release Management System (Dev → QA → Prod)

## Overview
This project implements a real-world release management system where
application artifacts are packaged and promoted across Dev, QA, and
Production servers created using Infrastructure as Code (Terraform).

## Architecture Diagram

```mermaid
flowchart LR
    Developer --> Controller
    Controller --> DEV
    DEV --> QA
    QA --> PROD
```

---

# 🧠 WHAT YOU CAN SAY IN INTERVIEW (CONFIDENTLY)

> “I provisioned Dev, QA, and Production servers using Terraform and built a release controller that promotes versioned artifacts across environments with testing and audit logging.”

This is **real-world DevOps language**.

---

# 🏆 WHY THIS PROJECT IS STRONG

✔ Real servers  
✔ IaC used correctly  
✔ Promotion logic  
✔ Testing proof  
✔ Audit trail  
✔ Clean documentation  

---

If you want next, I can:
- Add **rollback logic**
- Integrate **Jenkins approvals**
- Review your **GitHub repo text line-by-line**

Just tell me 👍
