<h1 align="center">Mustafa Nabil Abdelraheem</h1>

<p align="center">
<b>AI &amp; Machine Learning Engineer and Researcher</b><br>
LLM agents and RAG, deep learning, computer vision, NLP, forecasting and data science.<br>
Every project below runs live, and every number is measured on data the model never saw.
</p>

<p align="center">
<a href="https://mustafa-elsherif.github.io"><img src="https://img.shields.io/badge/Portfolio-0E4F3C?style=flat-square&logo=githubpages&logoColor=white" alt="Portfolio"></a>
<a href="https://www.linkedin.com/in/mustafa-elsherif-77b74729a"><img src="https://img.shields.io/badge/LinkedIn-0E4F3C?style=flat-square&logo=linkedin&logoColor=white" alt="LinkedIn"></a>
<a href="mailto:mustafaelsherif99@gmail.com"><img src="https://img.shields.io/badge/Email-0E4F3C?style=flat-square&logo=gmail&logoColor=white" alt="Email"></a>
<a href="https://doi.org/10.5281/zenodo.24616025"><img src="https://img.shields.io/badge/Preprint-10.5281%2Fzenodo.24616025-0E4F3C?style=flat-square" alt="Preprint DOI"></a>
</p>

---

I build AI systems end to end: the data work, the model, an API, and an interface people can actually open. I care most about the step that decides whether a result is real, which is choosing a fair baseline and testing on a split that does not leak.

- Third-year Data Science & AI student at **ElSewedy University of Technology**, Cairo (B.Tech awarded by Amity University, expected 2028)
- Single author of a preprint on **neural choice decoding** across ten mice ([DOI](https://doi.org/10.5281/zenodo.24616025))
- Co-author of a paper under submission on **telemetry poisoning against reinforcement learning routing**
- Data Science & AI intern at **Egyptian Arab Land Bank** (2025): credit scoring and risk models
- **Winner, NASA Space Apps Challenge 2026** in Cairo with the Field Shift team
- **AEGIS X** team, AI Summit Hackathon 2026, Agentic AI track, final round in December

Open to freelance projects, research internships and graduate programs.

---

## Featured work

### [AEGIS X](https://github.com/Mustafa-elsherif/aegis-x) · [live demo](https://aegis-x-juk8.onrender.com)
Eleven agents turn the first raw reports of a fire, explosion or chemical release into a checked Incident Action Plan. The language model reads reports and writes messages; every distance, head count and travel time comes from a deterministic tool and is logged with its source. Three independent gates stop the run before an unsupported claim reaches a decision maker. Hazard zones come from physics models, casualties are routed by min-cost flow on the real road network, and alerts go out in five languages plus an Egyptian Arabic SMS.

On five real reference incidents: 5/5 classified correctly, 0 unsupported claims reached a plan, 56/56 physics tests pass, 1.1 s average run time.
<br><sub>LangGraph, Gemini, multi-agent, YOLO11, PyTorch, Hugging Face, ONNX Runtime, OR-Tools, FastAPI, React, MapLibre, Docker</sub>

### [Volition](https://github.com/Mustafa-elsherif/volition) · [live demo](https://mustafa-elsherif.github.io/volition/) · [preprint](https://doi.org/10.5281/zenodo.24616025)
A region-tagged set transformer that reads neural population activity in the 0.1 s before a mouse moves and predicts which way it chose. One shared model reads sessions with completely different neurons, runs in the browser, and shows the attention over neurons and brain regions behind each prediction. Built on the IBL Brain-Wide Map, ten sessions from ten mice.

Held-out ROC AUC 0.78 [0.75, 0.81], calibration error 0.044. The paper also reports what did not work: pretraining gave no gain and transfer to an unseen animal stays near chance.
<br><sub>PyTorch, set transformers, ONNX Runtime Web, FastAPI</sub>

### [SkyWarden](https://github.com/Mustafa-elsherif/skywarden) · [live demo](https://mustafa-elsherif.github.io/skywarden/)
Drone detection that runs entirely in the browser. A fine-tuned YOLOv8n finds drones in an image or video frame, and a rule-based threat read-out explains the result. The same ONNX model serves a FastAPI endpoint and a grounded analyst assistant.

Precision 0.957, recall 0.887, mAP@50 0.932 on 203 held-out images.
<br><sub>YOLOv8, PyTorch, Ultralytics, ONNX Runtime Web, FastAPI, RAG with Gemini</sub>

### [Tenura](https://github.com/Mustafa-elsherif/tenura) · [live demo](https://mustafa-elsherif.github.io/tenura/)
Employee attrition and workforce risk. Scores every employee, explains each score with SHAP drivers, maps it to a retention action, and answers questions through an assistant grounded in the data. Full English and Arabic interface with right-to-left layout.

Test ROC AUC 0.790 with a calibrated model chosen by cross-validation against Random Forest and XGBoost.
<br><sub>scikit-learn, XGBoost, SHAP, Gemini assistant, FastAPI, React, Docker, GitHub Actions</sub>

### [Facet](https://github.com/Mustafa-elsherif/facet) · [live demo](https://mustafa-elsherif.github.io/facet/)
Diamond price intelligence: a fair-value estimate with an 80% range, the attributes that moved the price, a deal finder that ranks stones listed below their modelled worth, and plain-English search. The production XGBoost trees run in the browser, so the demo matches the API exactly.

R² 0.983 and MAE $259 on held-out stones, against $460 for a Ridge baseline.
<br><sub>XGBoost, SHAP, Gemini assistant, FastAPI, pytest</sub>

### [Pharos](https://github.com/Mustafa-elsherif/pharos-demand-intelligence) · [live demo](https://mustafa-elsherif.github.io/pharos-demand-intelligence/)
Pharmacy demand intelligence from six years of daily sales: a 30-day forecast per drug group with an uncertainty band, restock and expiry alerts, unusual-sales detection, and a drug-information assistant that declines dosing questions.

25.1% lower MAE than a seasonal-naive baseline, averaged over eight drug groups.
<br><sub>XGBoost, Isolation Forest, time series, FastAPI, RAG with Gemini</sub>

### [Larder](https://github.com/Mustafa-elsherif/larder) · [live demo](https://mustafa-elsherif.github.io/larder/)
Recipe discovery from what is already in your kitchen: pantry search, "more like this" recommendations from a recipe embedding, nutrition estimates where the data has none, and a multilingual cooking assistant.

Recommended neighbours share category tags 6x more often than random pairs; nutrition estimates beat a median baseline on every nutrient.
<br><sub>TF-IDF, truncated SVD embeddings, ridge regression, FastAPI, RAG with Gemini</sub>

---

## Studies and interactive tools

| Project | The question it answers | Result on held-out data |
|---|---|---|
| [Kerbfolio](https://github.com/Mustafa-elsherif/kerbfolio) · [open](https://mustafa-elsherif.github.io/kerbfolio/) | How often is a recorded road injury serious or fatal, by road user, age, lighting and speed limit? | Trained on 2023, tested on all 123,323 casualties of 2025: macro F1 0.608 |
| [Touchline Fold](https://github.com/Mustafa-elsherif/touchlinefold) · [open](https://mustafa-elsherif.github.io/touchlinefold/) | What could team ratings have said about the 2026 World Cup before kickoff? | Elo and Poisson model, 60.6% match accuracy over 104 games, with every miss shown |
| [Relayfinch](https://github.com/Mustafa-elsherif/relayfinch) · [open](https://mustafa-elsherif.github.io/relayfinch/) | Should a customer message go to the support agent, the sales agent, or a person? | 33 KB neural router, macro F1 0.950, runs in the browser |
| [Nidarae](https://github.com/Mustafa-elsherif/nidarae) · [open](https://mustafa-elsherif.github.io/nidarae/) | Can a maternal health guide answer in English, Kiswahili and Arabic with a source for every answer? | Multilingual E5 with a trained projection, 78 of 84 validation queries ranked first |
| [Loupeleaf](https://github.com/Mustafa-elsherif/loupeleaf) · [open](https://mustafa-elsherif.github.io/loupeleaf/) | Why is the typical Ideal-cut diamond cheaper than the typical Fair-cut one? | Gradient boosting, R² 0.981 on group-held-out stones |
| [Mazeweft](https://github.com/Mustafa-elsherif/mazeweft) · [open](https://mustafa-elsherif.github.io/mazeweft/) | How do six search algorithms trade path length against traversal cost? | A*, Dijkstra, BFS, bidirectional BFS, DFS and greedy, replayed step by step |
| [Voltquill](https://github.com/Mustafa-elsherif/voltquill) · [open](https://mustafa-elsherif.github.io/voltquill/) | How do 10-bit ADC readings become voltage, current and resistance? | Browser instrument with Arduino Uno firmware and a simulator |

---

## Research and team projects

**Region-tagged set transformer for shared choice decoding** (2026, single author). Preprint on Zenodo, code and browser demo in [Volition](https://github.com/Mustafa-elsherif/volition).

**Robustness of deep reinforcement learning routing to telemetry poisoning in SDN** (2026, co-author, paper submitted). I ran the poisoning experiments: PPO routing agents on an NSFNET-style topology, several traffic loads and attack strengths, compared with shortest-path heuristics. [Repository](https://github.com/BakhoMounir/RL_SEC)

**Field Shift, NASA Space Apps Challenge 2026** (team, winner in Cairo). Crop-rotation decision support for the North Nile Delta. My part was the Sentinel-2 and Landsat pipeline on Google Earth Engine. [Repository](https://github.com/omardiab9951/Field-Shift-Adapting-Farms-with-NASA-Data-2026)

**Anti-money-laundering cluster** (team). Spark, Kafka and ClickHouse across two machines, batch ETL and streaming detection on the IBM AML transactions data. [Repository](https://github.com/Mohamed-sa3d200/Anti-Money-Laundering-Analytics-and-Detection-Cluster)

**One service, four deployments** (team, cloud computing). The same service on a VM, in containers, on Kubernetes and as a hybrid, compared with our own measurements. I owned the container stage. [Repository](https://github.com/kareem-diaa/Password-Strength-Checker)

---

## Skills, and where to see them

| Area | What I use | Shown in |
|---|---|---|
| **LLMs and agents** | LangGraph multi-agent pipelines, Google Gemini (`google-genai`), tool calling, Pydantic structured outputs, validation gates and guardrails | AEGIS X, Tenura, Facet, Pharos, Larder, SkyWarden, Volition |
| **RAG and retrieval** | Retrieval-grounded assistants that cite their sources, TF-IDF and embedding retrieval, hybrid lexical and semantic ranking, offline fallback when no API key is set | SkyWarden, Pharos, Larder, Tenura, Nidarae |
| **Hugging Face** | Transformers pipelines (zero-shot BART), multilingual E5 embeddings with `@huggingface/tokenizers`, mT5-small fine-tuning, datasets from the Hub (D-Fire) | Relayfinch, Nidarae, AEGIS X |
| **Deep learning** | PyTorch, set transformers and attention, self-supervised pretraining, YOLOv8 and YOLO11 object detection, transfer learning, ONNX export | Volition, SkyWarden, AEGIS X |
| **Machine learning** | scikit-learn, XGBoost, gradient boosting, Random Forest, logistic regression, probability calibration, SHAP explanations, Isolation Forest | Tenura, Facet, Pharos, Kerbfolio, Loupeleaf |
| **Data science and statistics** | pandas, NumPy, SciPy, statsmodels, bootstrap confidence intervals, Wilcoxon and McNemar tests, time-based and group-based splits that do not leak | Volition, Kerbfolio, Relayfinch, Loupeleaf, Touchline Fold |
| **NLP** | Intent classification, multilingual semantic search (English, Kiswahili, Arabic), Arabic right-to-left interfaces, Egyptian Arabic message generation | Relayfinch, Nidarae, AEGIS X, Tenura |
| **Forecasting** | Lag, rolling and calendar features, seasonal baselines, 30-day outlooks with uncertainty bands, Elo and Poisson match models | Pharos, Touchline Fold |
| **Optimisation and geospatial** | OR-Tools min-cost flow, NetworkX, GeoPandas, Uber H3, OpenStreetMap, Google Earth Engine (Sentinel-2, Landsat) | AEGIS X, Field Shift |
| **Reinforcement learning** | PPO routing agents, adversarial telemetry poisoning experiments | RL routing paper |
| **Big data** | Apache Spark, Kafka, ClickHouse, multi-node Docker clusters, Hadoop and Airflow | AML cluster, NTI Big Data track |
| **Shipping** | FastAPI, React, TypeScript, Vite, ONNX Runtime Web, Docker, Kubernetes, Render, GitHub Actions, GitHub Pages, pytest, Playwright | All featured projects, CET322 deployments |

**Languages:** Python, SQL, JavaScript, TypeScript, Java, C++

## Certificates

Supervised Machine Learning: Regression and Classification (DeepLearning.AI and Stanford), Unsupervised Learning, Recommenders and Reinforcement Learning (DeepLearning.AI), AI For Everyone (DeepLearning.AI), Introduction to IT and AWS Cloud (AWS), Introduction to IoT and Embedded Systems (UC Irvine), Big Data V5.5 (NTI and Huawei), AI Ambassador Program (NTI).
