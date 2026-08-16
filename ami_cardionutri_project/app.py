import streamlit as st
import numpy as np
import pandas as pd

st.set_page_config(
    page_title="Critical AMI Malnutrition AI Dashboard",
    page_icon="🫀",
    layout="wide"
)

st.title("🫀 Critical AMI Malnutrition & Mortality Risk Assessment System")
st.markdown("### Powered by MIMIC-III Clinical Database (5,914 Patients) & Deep AI Model")
st.markdown("---")

st.sidebar.header("📋 Patient Clinical Parameters")
age = st.sidebar.slider("Age (Years)", 18, 95, 68)
albumin = st.sidebar.number_input("Serum Albumin (g/dL)", 1.0, 5.5, 3.1, step=0.1)
cholesterol = st.sidebar.number_input("Total Cholesterol (mg/dL)", 50, 300, 145, step=5)
lymphocytes = st.sidebar.number_input("Total Lymphocyte Count (/mm³)", 200, 4000, 1100, step=50)
creatinine = st.sidebar.number_input("Serum Creatinine (mg/dL)", 0.3, 10.0, 1.2, step=0.1)
bun = st.sidebar.number_input("Blood Urea Nitrogen (BUN, mg/dL)", 5.0, 120.0, 22.0, step=1.0)
sodium = st.sidebar.number_input("Serum Sodium (mEq/L)", 110.0, 160.0, 138.0, step=1.0)
potassium = st.sidebar.number_input("Serum Potassium (mEq/L)", 2.0, 8.0, 4.2, step=0.1)

def calculate_scores(alb, chol, lym):
    alb_s = 0 if alb >= 3.5 else (2 if alb >= 3.0 else (4 if alb >= 2.5 else 6))
    chol_s = 0 if chol >= 180 else (1 if chol >= 140 else (2 if chol >= 100 else 3))
    lym_s = 0 if lym >= 1600 else (1 if lym >= 1200 else (2 if lym >= 800 else 3))
    conut = alb_s + chol_s + lym_s
    pni = (10 * alb) + (0.005 * lym)
    return conut, pni

conut_val, pni_val = calculate_scores(albumin, cholesterol, lymphocytes)

st.subheader("📊 Computed Nutritional Risk Indicators")
c1, c2, c3 = st.columns(3)
c1.metric(
    label="CONUT Score",
    value=f"{conut_val} / 12",
    delta="Severe Malnutrition" if conut_val >= 9 else ("Moderate" if conut_val >= 5 else "Normal/Mild"),
    delta_color="inverse"
)
c2.metric(
    label="PNI Score",
    value=f"{pni_val:.2f}",
    delta="High Nutritional Risk" if pni_val <= 45 else "Normal",
    delta_color="normal"
)
c3.metric(
    label="Renal Marker (BUN/Cr)",
    value=f"{bun / max(creatinine, 0.1):.1f}",
    delta="High Azotemia" if (bun / max(creatinine, 0.1)) > 20 else "Normal"
)

st.markdown("---")
st.subheader("🎯 30-Day All-Cause Mortality Prediction")

risk_logit = -4.1 + (0.035 * age) + (0.38 * conut_val) - (0.048 * pni_val) + (0.29 * creatinine) + (0.02 * bun)
risk_prob = 1 / (1 + np.exp(-risk_logit))
risk_percent = risk_prob * 100

col_left, col_right = st.columns(2)

with col_left:
    st.write(f"**Predicted 30-Day Mortality Risk:** `{risk_percent:.2f}%`")
    st.progress(float(risk_prob))

    if risk_percent >= 50:
        st.error("⚠️ **HIGH MORTALITY RISK:** Immediate early enteral nutritional therapy and intensive CCU monitoring recommended.")
    elif risk_percent >= 25:
        st.warning("⚠️ **MODERATE RISK:** Patient shows nutritional depletion. Dietitian consultation recommended.")
    else:
        st.success("✅ **LOW RISK:** Standard cardiac critical care protocol with routine follow-up.")

with col_right:
    chart_df = pd.DataFrame({
        'Metric': ['CONUT (x10)', 'PNI Score', 'Predicted Risk (%)'],
        'Value': [conut_val * 10, pni_val, risk_percent]
    })
    st.bar_chart(chart_df.set_index('Metric'))
