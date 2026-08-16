🫀 AMI CardioNutri AI
Clinical Malnutrition & 30-Day Mortality Risk Assessment Mobile Application
  

AMI CardioNutri AI is a real-time, offline-capable clinical decision support mobile application designed for Coronary Care Units (CCU) and Intensive Care Units (ICU). It utilizes multimodal biochemical and nutritional biomarkers to instantaneously evaluate nutritional risk (CONUT & PNI) and predict 30-day all-cause mortality in critically ill Acute Myocardial Infarction (AMI) patients.


📲 Download & Install (Android APK)
👉 Download Latest APK (v1.0.0)

Download the .apk file directly to your Android phone, tap install, and run 100% offline with zero internet requirement.


🌟 Key Features
100% Offline Point-of-Care Prediction: Real-time on-device mathematical inference without external API or cloud dependency.
Multimodal Nutritional Scoring Engine:
CONUT Score (0-12): Automatic computation from Serum Albumin, Total Cholesterol, and Lymphocyte count.
PNI Score: Automatic immuno-nutritional risk calculation.
BUN/Creatinine Ratio: Instant renal impairment & azotemia screening.
AI 30-Day Mortality Risk Prediction: Probability gauge with categorized clinical alert tiers (Low, Moderate, High).
Evidence-Based Clinical Guidance: Automated bedside dietary and CCU monitoring recommendations.
Modern Medical Dark Theme: Clean UI built with Flutter Material 3.


🔬 Research & Machine Learning Foundation
This mobile application is driven by an experimental benchmark study trained and validated on 5,914 critical AMI patients from the MIMIC-III clinical database.
Benchmark Performance:
Random Forest Classifier: Accuracy = 86.22%, ROC-AUC = 0.8564, F1-Score = 0.5163
Proposed Multimodal Deep Net: Accuracy = 84.28%, ROC-AUC = 0.8052
Log-Rank Survival Divergence: $p = 1.9966 \times 10^{-28}$ (Kaplan-Meier analysis)
Model Calibration: Brier Score = 0.1047


📋 Input Parameters Supported
Patient Age (Years)
Serum Albumin ($\text{g/dL}$)
Total Cholesterol ($\text{mg/dL}$)
Total Lymphocyte Count ($/\text{mm}^3$)
Serum Creatinine ($\text{mg/dL}$)
Blood Urea Nitrogen (BUN) ($\text{mg/dL}$)
Serum Sodium ($\text{mEq/L}$)
Serum Potassium ($\text{mEq/L}$)


🛠️ How to Build from Source
# Clone the repository

git clone https://github.com/your-username/ami-cardionutri-ai.git

# Navigate to project directory

cd ami-cardionutri-ai

# Install Flutter dependencies

flutter pub get

# Run on connected Android device

flutter run

# Build release APK

flutter build apk --release


⚠️ Medical Disclaimer
This application is intended strictly for research and clinical decision support purposes. It is not a substitute for professional clinical judgment, comprehensive diagnostic evaluation, or personalized medical care.


👨‍💻 Author
Md. Saifullah
Department of Computer Science and Engineering, University of Liberal Arts Bangladesh
Contact: ahmedsaifullah00@gmail.com

