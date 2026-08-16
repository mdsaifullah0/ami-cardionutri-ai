import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const AmiCareApp());
}

class AmiCareApp extends StatelessWidget {
  const AmiCareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AMI Malnutrition & Risk AI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.red,
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        cardColor: const Color(0xFF1E293B),
        useMaterial3: true,
      ),
      home: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  double _age = 68;
  double _albumin = 3.1;
  double _cholesterol = 145;
  double _lymphocytes = 1100;
  double _creatinine = 1.2;
  double _bun = 22;
  double _sodium = 138;
  double _potassium = 4.2;

  int get conutScore {
    int albS = _albumin >= 3.5 ? 0 : (_albumin >= 3.0 ? 2 : (_albumin >= 2.5 ? 4 : 6));
    int cholS = _cholesterol >= 180 ? 0 : (_cholesterol >= 140 ? 1 : (_cholesterol >= 100 ? 2 : 3));
    int lymS = _lymphocytes >= 1600 ? 0 : (_lymphocytes >= 1200 ? 1 : (_lymphocytes >= 800 ? 2 : 3));
    return albS + cholS + lymS;
  }

  double get pniScore {
    return (10 * _albumin) + (0.005 * _lymphocytes);
  }

  double get mortalityRisk {
    double logit = -4.1 + (0.035 * _age) + (0.38 * conutScore) - (0.048 * pniScore) + (0.29 * _creatinine) + (0.02 * _bun);
    double prob = 1 / (1 + exp(-logit));
    return prob * 100;
  }

  Color get riskColor {
    if (mortalityRisk >= 50) return Colors.redAccent;
    if (mortalityRisk >= 25) return Colors.orangeAccent;
    return Colors.greenAccent;
  }

  String get riskTier {
    if (mortalityRisk >= 50) return "HIGH RISK (Severe)";
    if (mortalityRisk >= 25) return "MODERATE RISK";
    return "LOW / STABLE RISK";
  }

  String get clinicalGuidance {
    if (mortalityRisk >= 50) {
      return "⚠️ Immediate early enteral nutrition (EN) and intensive CCU monitoring recommended.";
    } else if (mortalityRisk >= 25) {
      return "⚠️ Early nutritional depletion detected. Dietitian consultation advised.";
    } else {
      return "✅ Standard cardiac critical care protocol with periodic screening.";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.favorite, color: Colors.redAccent),
            SizedBox(width: 8),
            Text("AMI CardioNutri AI", style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        backgroundColor: const Color(0xFF1E293B),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: riskColor.withValues(alpha: 0.5), width: 2),
                boxShadow: [
                  BoxShadow(color: riskColor.withValues(alpha: 0.2), blurRadius: 10, offset: const Offset(0, 4)),
                ],
              ),
              child: Column(
                children: [
                  const Text("30-Day Mortality Risk Prediction", style: TextStyle(color: Colors.grey, fontSize: 14)),
                  const SizedBox(height: 8),
                  Text(
                    "${mortalityRisk.toStringAsFixed(1)}%",
                    style: TextStyle(color: riskColor, fontSize: 44, fontWeight: FontWeight.bold),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(color: riskColor.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(20)),
                    child: Text(riskTier, style: TextStyle(color: riskColor, fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    clinicalGuidance,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildMetricBadge(
                    "CONUT Score",
                    "$conutScore / 12",
                    conutScore >= 5 ? "Malnourished" : "Normal",
                    conutScore >= 5 ? Colors.orangeAccent : Colors.greenAccent,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildMetricBadge(
                    "PNI Score",
                    pniScore.toStringAsFixed(1),
                    pniScore <= 45 ? "High Risk" : "Normal",
                    pniScore <= 45 ? Colors.redAccent : Colors.greenAccent,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildMetricBadge(
                    "BUN/Cr Ratio",
                    (_bun / max(_creatinine, 0.1)).toStringAsFixed(1),
                    (_bun / max(_creatinine, 0.1)) > 20 ? "High" : "Normal",
                    (_bun / max(_creatinine, 0.1)) > 20 ? Colors.orangeAccent : Colors.greenAccent,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Text("Patient Clinical Parameters", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            _buildSliderCard("Age", "${_age.toInt()} Years", _age, 18, 95, (val) => setState(() => _age = val)),
            _buildSliderCard("Serum Albumin", "${_albumin.toStringAsFixed(1)} g/dL", _albumin, 1.0, 5.5, (val) => setState(() => _albumin = val)),
            _buildSliderCard("Total Cholesterol", "${_cholesterol.toInt()} mg/dL", _cholesterol, 50, 300, (val) => setState(() => _cholesterol = val)),
            _buildSliderCard("Lymphocyte Count", "${_lymphocytes.toInt()} /mm³", _lymphocytes, 200, 4000, (val) => setState(() => _lymphocytes = val)),
            _buildSliderCard("Serum Creatinine", "${_creatinine.toStringAsFixed(1)} mg/dL", _creatinine, 0.3, 10.0, (val) => setState(() => _creatinine = val)),
            _buildSliderCard("BUN", "${_bun.toInt()} mg/dL", _bun, 5, 120, (val) => setState(() => _bun = val)),
            _buildSliderCard("Serum Sodium", "${_sodium.toInt()} mEq/L", _sodium, 110, 160, (val) => setState(() => _sodium = val)),
            _buildSliderCard("Serum Potassium", "${_potassium.toStringAsFixed(1)} mEq/L", _potassium, 2.0, 8.0, (val) => setState(() => _potassium = val)),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricBadge(String title, String value, String subtitle, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: const Color(0xFF1E293B), borderRadius: BorderRadius.circular(12)),
      child: Column(
        children: [
          Text(title, style: const TextStyle(color: Colors.grey, fontSize: 11)),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 2),
          Text(subtitle, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildSliderCard(String label, String displayVal, double currentVal, double min, double max, ValueChanged<double> onChanged) {
    return Card(
      color: const Color(0xFF1E293B),
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(label, style: const TextStyle(fontSize: 14, color: Colors.white70)),
                Text(displayVal, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.redAccent)),
              ],
            ),
            Slider(
              value: currentVal,
              min: min,
              max: max,
              activeColor: Colors.redAccent,
              inactiveColor: Colors.grey.shade800,
              onChanged: onChanged,
            ),
          ],
        ),
      ),
    );
  }
}
