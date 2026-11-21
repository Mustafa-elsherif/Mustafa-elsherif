<h1 align="center">Mustafa Nabil Abdelraheem</h1>

<p align="center">
  <b>Data Scientist · Machine Learning Engineer</b><br>
  I clean messy data, build models that are validated properly, and ship them where people can use them.
</p>

<p align="center">
  <a href="https://www.linkedin.com/in/mustafa-elsherif-77b74729a"><img src="https://img.shields.io/badge/LinkedIn-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white"></a>
  <a href="mailto:mustafaelsherif99@gmail.com"><img src="https://img.shields.io/badge/Email-D14836?style=for-the-badge&logo=gmail&logoColor=white"></a>
  <img src="https://img.shields.io/badge/Cairo,%20Egypt-333?style=for-the-badge&logo=googlemaps&logoColor=white">
</p>

---

### About

Data Science & AI engineer working across the full pipeline — raw data, cleaning, modelling, and a deployed interface someone can actually click.

Currently a **Data Science & AI intern at EALB Bank**, where I build credit-scoring and risk models on financial data. Graduate of the **NTI AI Ambassador Program** and the **NTI × Huawei Egyptian Talent Academy (Big Data track)**. **Winner, NASA Space Apps Challenge 2026.** Co-author of a research paper on the robustness of deep reinforcement learning routing under telemetry poisoning in software-defined networks.

What I care about is the part most pipelines get wrong: missing values that are not stored as blanks, evaluation splits that quietly leak, and results reported without a test of whether they are real.

---

### Tech

<p>
  <img src="https://img.shields.io/badge/Python-3776AB?style=flat-square&logo=python&logoColor=white">
  <img src="https://img.shields.io/badge/SQL-4479A1?style=flat-square&logo=postgresql&logoColor=white">
  <img src="https://img.shields.io/badge/pandas-150458?style=flat-square&logo=pandas&logoColor=white">
  <img src="https://img.shields.io/badge/NumPy-013243?style=flat-square&logo=numpy&logoColor=white">
  <img src="https://img.shields.io/badge/scikit--learn-F7931E?style=flat-square&logo=scikit-learn&logoColor=white">
  <img src="https://img.shields.io/badge/PyTorch-EE4C2C?style=flat-square&logo=pytorch&logoColor=white">
  <img src="https://img.shields.io/badge/TensorFlow-FF6F00?style=flat-square&logo=tensorflow&logoColor=white">
  <img src="https://img.shields.io/badge/Transformers-FFD21E?style=flat-square&logo=huggingface&logoColor=black">
  <img src="https://img.shields.io/badge/Apache%20Spark-E25A1C?style=flat-square&logo=apachespark&logoColor=white">
  <img src="https://img.shields.io/badge/Databricks-FF3621?style=flat-square&logo=databricks&logoColor=white">
  <img src="https://img.shields.io/badge/Streamlit-FF4B4B?style=flat-square&logo=streamlit&logoColor=white">
  <img src="https://img.shields.io/badge/Plotly-3F4F75?style=flat-square&logo=plotly&logoColor=white">
  <img src="https://img.shields.io/badge/Power%20BI-F2C811?style=flat-square&logo=powerbi&logoColor=black">
  <img src="https://img.shields.io/badge/Docker-2496ED?style=flat-square&logo=docker&logoColor=white">
  <img src="https://img.shields.io/badge/Git-F05032?style=flat-square&logo=git&logoColor=white">
</p>

---

### Live projects

| Project | What it does | Live |
|---|---|---|
| **[HR Analytics AI System](https://github.com/Mustafa-elsherif/HR-Analytics-AI-System-v2)** | Attrition prediction on 1,470 employees × 35 features. Random Forest at 88.98% accuracy (F1 0.87); K-Means flags 194 high-risk employees (13.2%). Built on Spark / Databricks. | [Open](https://hr-analytics-ai-system.streamlit.app) |
| **[Diamond Price Analysis](https://github.com/Mustafa-elsherif/dm-diamonds-analysis)** | 53,772 records through the full CRISP-DM cycle. Polynomial + Ridge pricing model (R² = 0.9858), 4-tier K-Means segmentation, One-Class SVM anomaly detection (538 flagged). | [Open](https://dm-diamonds-analysis.streamlit.app) |
| **[Multilingual Health QA](https://github.com/Mustafa-elsherif/multilingual-health-qa)** | Maternal & reproductive health QA in 5 low-resource African languages. mT5-small fine-tuned on 29,815 samples across 6 language-country configs (ROUGE-L 0.7215). Zindi × ITU challenge. | — |

---

### Selected work

**[Road Casualty Severity — cleaning pipeline, dashboard & KSI model](https://github.com/Mustafa-elsherif/cet341-data-cleansing-preprocessing)**
Three raw government tables merged into one trustworthy dataset of **389,132 casualty records**. The raw file reports 30 missing cells out of 22.9 million. The real figure is **1,233,635 (5.37%)**, hidden as the code -1 — so a mean driver age taken from the raw column silently averages in 22,168 values of −1. This project quantifies the damage, fixes it with a logged reproducible pipeline, and predicts killed-or-seriously-injured using only information available before the outcome is known.

**[KIO Intent Router — trained classifier vs zero-shot decision model](https://github.com/Mustafa-elsherif/kio-intent-router)**
The same routing decision built two ways and compared head to head: a cross-validated SVM / logistic classifier against a zero-shot transformer returning a validated structured decision. **Macro F1 0.950 vs 0.583.** They disagree on 7 held-out messages and the decision model is right on all 7 — exact McNemar *p* = 0.0156. The classifier is not broken; its learning curve is still climbing at 40 labelled examples, which is the actual finding.

**[PMSM Rotor Temperature — estimation after a monitoring restart](https://github.com/Mustafa-elsherif/pmsm-restart-estimation)**
Estimating permanent-magnet temperature when the motor's earlier operating history is unavailable. **1,330,816 sensor readings** at 2 Hz across 69 operating profiles (~185 hours), split at profile level rather than row level so no profile appears on both sides of the evaluation.

**[World Cup 2026 Goal Prediction](https://github.com/Mustafa-elsherif/worldcup2026-prediction)** · **[Maze Solver AI](https://github.com/Mustafa-elsherif/maze-solver-ai)** — Zindi challenge pipeline (RF / XGBoost / LightGBM across 17 engineered features) and a BFS / DFS / A* search agent with a decision-tree path-risk model.

---

### Also working on

Neural decoding of pre-movement brain signals · Reinforcement learning for network routing and its robustness to telemetry poisoning · Federated learning for IoT intrusion detection · Big data pipelines (Hadoop, Spark, Kafka, Airflow) · Cloud deployment (VMs, Docker, Kubernetes)

---

### Certifications

Supervised Machine Learning: Regression and Classification — **DeepLearning.AI & Stanford** · Unsupervised Learning, Recommenders & Reinforcement Learning — **DeepLearning.AI** · AI For Everyone — **DeepLearning.AI** · Introduction to IT and AWS Cloud — **AWS** · Introduction to IoT and Embedded Systems — **UC Irvine** · Claude 101 — **Anthropic** · AI Ambassador Program — **NTI** · Egyptian Talent Academy, Big Data — **NTI × Huawei**

*In progress:* IBM Data Science Professional Certificate · NLP Specialization (DeepLearning.AI)

---

<p align="center"><i>Open to freelance work and research collaboration.</i></p>
