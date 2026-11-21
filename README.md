<h1 align="center">Mustafa Nabil Abdelraheem</h1>

<p align="center">
  <b>AI &amp; Machine Learning Engineer</b><br>
  LLM systems and agents · Deep learning · NLP · Big data · Shipped, not left in a notebook
</p>

<p align="center">
  <a href="https://mustafa-elsherif.github.io"><img src="https://img.shields.io/badge/Portfolio-0E4F3C?style=for-the-badge&logo=githubpages&logoColor=white"></a>
  <a href="https://www.linkedin.com/in/mustafa-elsherif-77b74729a"><img src="https://img.shields.io/badge/LinkedIn-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white"></a>
  <a href="mailto:mustafaelsherif99@gmail.com"><img src="https://img.shields.io/badge/Email-D14836?style=for-the-badge&logo=gmail&logoColor=white"></a>
  <img src="https://img.shields.io/badge/Cairo,%20Egypt-333?style=for-the-badge&logo=googlemaps&logoColor=white">
</p>

---

## About

I build AI systems end to end: LLM and agent pipelines, fine-tuned transformers, deep learning models, and the data platforms underneath them.

Currently a **Data Science & AI intern at EALB Bank**, building credit-scoring and risk models on financial data. Graduate of the **NTI AI Ambassador Program**, Big Data intern at the **National Telecommunication Institute**, and alumnus of the **NTI × Huawei Egyptian Talent Academy**. **Winner, NASA Space Apps Challenge 2026.** Co-author of a research paper on the robustness of deep reinforcement learning routing to telemetry poisoning.

The part I care about is the part that decides whether a system survives contact with reality: choosing the model the problem actually needs, evaluating it on a split that does not leak, and reporting the number that holds up rather than the one that flatters.

---

## Tech

**Languages** Python · SQL · Java · C++

**LLM & agents** Hugging Face Transformers · zero-shot classification · intent routing · RAG · structured outputs · prompt engineering

**Deep learning** PyTorch · TensorFlow · neural networks · transformer fine-tuning (mT5) · CNNs · reinforcement learning (PPO)

**Machine learning** scikit-learn · XGBoost · LightGBM · classification · regression · time series · clustering · anomaly detection

**Big data** Apache Spark · PySpark · Databricks · Hadoop · Kafka · Airflow

**Data** pandas · NumPy · cleaning and auditing pipelines · feature engineering · PostgreSQL · MySQL

**Visualisation** Plotly · Matplotlib · Seaborn · Streamlit · Power BI · Tableau

**Deploy** Docker · Kubernetes · cloud VMs · Google Earth Engine · Git

---

## Live projects

| Project | What it does | Live |
|---|---|---|
| **[HR Analytics AI System](https://github.com/Mustafa-elsherif/HR-Analytics-AI-System-v2)** | Attrition prediction on 1,470 employees × 35 features, built on Spark and Databricks. Random Forest at 88.98% accuracy (F1 0.87); K-Means flags 194 high-risk employees (13.2%). | [Open](https://hr-analytics-ai-system.streamlit.app) |
| **[Diamond Price Analysis](https://github.com/Mustafa-elsherif/dm-diamonds-analysis)** | 53,772 records through the full CRISP-DM cycle. Polynomial + Ridge pricing model (R² = 0.9858), 4-tier segmentation, one-class SVM anomaly detection (538 flagged). | [Open](https://dm-diamonds-analysis.streamlit.app) |

---

## Selected work

### [KIO Intent Router](https://github.com/Mustafa-elsherif/kio-intent-router) — the routing layer under a two-agent system
A customer-facing assistant with a support agent and a sales agent needs one decision before anything else happens: which agent gets the message. Route it wrong and retrieval searches the wrong knowledge base, so the answer cannot recover. I built that router twice — a cross-validated SVM against a zero-shot transformer returning a validated structured decision — and tested both on the same held-out messages.

**Macro F1 0.950 vs 0.583.** They disagree on 7 messages and the zero-shot model is right on all 7 (exact McNemar *p* = 0.0156). The classifier is not broken; its learning curve is still climbing at 40 labelled examples, which is the finding worth reporting.

### [Multilingual Health QA](https://github.com/Mustafa-elsherif/multilingual-health-qa) — fine-tuned transformer, five low-resource languages
Maternal and reproductive health question answering in African languages most models never see. mT5-small fine-tuned across 6 language-country configurations on 29,815 samples, **ROUGE-L 0.7215**, scored per language so the weakest one stays visible instead of hiding inside an average. Zindi × ITU AI/ML challenge.

### [Road Casualty Severity](https://github.com/Mustafa-elsherif/cet341-data-cleansing-preprocessing) — the data work a model depends on
Three raw government tables merged into one dataset of **389,132 casualty records**, every transformation logged. The raw file reports 30 missing cells out of 22.9 million; the real figure is **1,233,635 (5.37%)**, stored as the code -1. A model trained on that file without checking is wrong before it starts. After the fix it predicts killed-or-seriously-injured using only what is known before the outcome.

### [PMSM Rotor Temperature](https://github.com/Mustafa-elsherif/pmsm-restart-estimation) — sensor time series after a monitoring restart
Estimating permanent-magnet temperature when the motor's earlier operating history is unavailable. **1,330,816 readings** at 2 Hz across 69 operating profiles, split at profile level rather than row level so no profile appears on both sides of the evaluation.

### Also
[World Cup 2026 goal prediction](https://github.com/Mustafa-elsherif/worldcup2026-prediction) (RF / XGBoost / LightGBM across 17 engineered features) · [Maze Solver AI](https://github.com/Mustafa-elsherif/maze-solver-ai) (BFS, DFS, A* with a decision-tree path-risk model)

---

## Research

**Robustness of deep reinforcement learning routing to telemetry poisoning in software-defined networks** — co-author. Ten PPO agents on an NSFNET-style topology, four threat models, an audit of thirteen prior DRL routing works. Finding: random noise degrades routing as much as the strongest targeted attack, and telemetry-reading heuristics degrade as much or more in 22 of 24 comparisons.

**Ongoing** — neural decoding of pre-movement brain signals · federated learning for IoT intrusion detection, where devices never share raw data · crop-rotation decision support on NASA Earth observation data (Sentinel-2 and Landsat, Google Earth Engine)

---

## Certifications

Supervised Machine Learning: Regression and Classification — **DeepLearning.AI & Stanford** · Unsupervised Learning, Recommenders & Reinforcement Learning — **DeepLearning.AI** · AI For Everyone — **DeepLearning.AI** · Introduction to IT and AWS Cloud — **AWS** · Introduction to IoT and Embedded Systems — **UC Irvine** · Claude 101 — **Anthropic** · Big Data V5.5 — **NTI × Huawei** · AI Ambassador Program — **NTI**

*In progress:* IBM Data Science Professional Certificate · NLP Specialization (DeepLearning.AI)

---

<p align="center"><i>Open to freelance work and research collaboration — <a href="https://mustafa-elsherif.github.io">mustafa-elsherif.github.io</a></i></p>
