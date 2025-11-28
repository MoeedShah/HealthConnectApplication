import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class HealthBlogScreen extends StatefulWidget {
  const HealthBlogScreen({super.key});

  @override
  State<HealthBlogScreen> createState() => _HealthBlogScreenState();
}

class _HealthBlogScreenState extends State<HealthBlogScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchText = "";

  final List<Map<String, dynamic>> blogs = [
    {
      "title": "Air Pollution: A Growing Health Crisis in Karachi",
      "author": "Dr. Ayesha Malik",
      "qualification": "MBBS, FCPS Pulmonology",
      "summary": [
        "Smog contributes to respiratory disorders.",
        "Asthma and COPD patients increasing yearly.",
        "Industrial and vehicle emissions main cause.",
        "No strict enforcement of emission laws.",
        "Need for immediate clean air policies."
      ],
      "url": "https://www.dawn.com/news/air-pollution-karachi-health-crisis"
    },
    {
      "title": "Diabetes on the Rise in Pakistan",
      "author": "Dr. Imran Shah",
      "qualification": "PhD Endocrinology",
      "summary": [
        "Pakistan among top 10 diabetes prevalent nations.",
        "Lifestyle and diet biggest contributors.",
        "More than 33 million affected in 2023.",
        "Early screening essential for prevention.",
        "Need for affordable medication access."
      ],
      "url": "https://tribune.com.pk/story/diabetes-pakistan-rise"
    },
    {
      "title": "Dengue Fever Outbreaks and Seasonal Patterns",
      "author": "Prof. Sara Qureshi",
      "qualification": "MPH, Virologist",
      "summary": [
        "Punjab worst hit during monsoon.",
        "High death toll due to late detection.",
        "Mosquito breeding control ineffective.",
        "Hospitals overcrowded during outbreaks.",
        "Community awareness programs essential."
      ],
      "url": "https://www.dawn.com/news/dengue-punjab"
    },
    {
      "title": "Malnutrition and Stunting in Rural Sindh",
      "author": "Dr. Bilal Khan",
      "qualification": "Nutritionist, WHO Consultant",
      "summary": [
        "Half of children under 5 undernourished.",
        "Poverty and lack of food diversity main causes.",
        "Protein-energy malnutrition widespread.",
        "Need for food subsidy & awareness.",
        "Govt launched food security programs."
      ],
      "url": "https://tribune.com.pk/story/malnutrition-sindh"
    },
    {
      "title": "Youth Mental Health Crisis",
      "author": "Dr. Farah Ahmed",
      "qualification": "Clinical Psychologist, PhD",
      "summary": [
        "Depression among youth at record levels.",
        "Social media major factor for anxiety.",
        "Need for campus counseling centers.",
        "Government mental health hotline launched.",
        "Parents need awareness for early detection."
      ],
      "url": "https://www.dawn.com/news/youth-mental-health"
    },
    {
      "title": "Cardiovascular Diseases Increasing Rapidly",
      "author": "Dr. Yasir Iqbal",
      "qualification": "Cardiologist, FRCP",
      "summary": [
        "Pakistan has 1 in 4 adults hypertensive.",
        "Fast food & obesity increasing heart issues.",
        "Lack of preventive health checkups.",
        "Heart attacks common in younger adults.",
        "Call for cardiac fitness programs nationwide."
      ],
      "url": "https://tribune.com.pk/story/heart-diseases-pakistan"
    },
    {
      "title": "Cancer Care Accessibility in Pakistan",
      "author": "Dr. Rubina Khalid",
      "qualification": "Oncologist, FCPS",
      "summary": [
        "Lack of cancer treatment centers in rural areas.",
        "Chemotherapy & radiotherapy costs very high.",
        "Late diagnosis increasing mortality rate.",
        "Private hospitals main treatment source.",
        "Free screening programs recommended."
      ],
      "url": "https://www.dawn.com/news/cancer-care-pakistan"
    },
    {
      "title": "Waterborne Diseases in Balochistan",
      "author": "Dr. Hassan Ali",
      "qualification": "Public Health Specialist, MPH",
      "summary": [
        "Cholera outbreaks linked to unsafe water.",
        "Lack of basic sanitation facilities.",
        "Women and children at high risk.",
        "Need for immediate water filtration plants.",
        "Community awareness critical."
      ],
      "url": "https://tribune.com.pk/story/waterborne-diseases-balochistan"
    },
    {
      "title": "COVID-19 Vaccination Gap Analysis",
      "author": "Dr. Maryam Naseer",
      "qualification": "Virologist, PhD",
      "summary": [
        "Rural vaccination rates lowest in South Asia.",
        "Conspiracy theories causing vaccine hesitancy.",
        "Shortage of mobile vaccination teams.",
        "Urban-rural health access disparity.",
        "WHO recommends rapid coverage campaigns."
      ],
      "url": "https://www.who.int/news/covid19-vaccination-pakistan"
    },
    {
      "title": "Polio Eradication Efforts Facing Resistance",
      "author": "Dr. Zain Ul Abidin",
      "qualification": "Epidemiologist, WHO",
      "summary": [
        "Tribal regions still reporting cases.",
        "Vaccine refusal due to misinformation.",
        "Attacks on vaccination teams persistent.",
        "Govt intensifies security for polio workers.",
        "Pakistan & Afghanistan still polio-endemic."
      ],
      "url": "https://www.unicef.org/polio-eradication-pakistan"
    },
    {
      "title": "Hypertension & Blood Pressure Crisis",
      "author": "Dr. Ali Raza",
      "qualification": "Hypertension Specialist",
      "summary": [
        "One-third population hypertensive.",
        "Unhealthy diet key reason.",
        "Salt intake higher than WHO limit.",
        "Low awareness of early screening.",
        "Affordable drugs need to be made available."
      ],
      "url": "https://tribune.com.pk/story/hypertension-pakistan"
    },
    {
      "title": "Hepatitis B & C: Silent Epidemic",
      "author": "Dr. Kamran Shaikh",
      "qualification": "Hepatologist, FCPS",
      "summary": [
        "Unsafe injections still widespread.",
        "Blood screening practices weak.",
        "Pakistan among highest carriers globally.",
        "Mass awareness programs ongoing.",
        "Vaccination drive expanding."
      ],
      "url": "https://www.who.int/news/hepatitis-pakistan"
    },
    {
      "title": "Maternal Mortality in KPK",
      "author": "Dr. Sumbul Tariq",
      "qualification": "Gynecologist, MS OBGYN",
      "summary": [
        "Shortage of skilled birth attendants.",
        "Lack of maternal health centers in villages.",
        "High mortality during delivery emergencies.",
        "Need for ambulance & midwife services.",
        "Govt committed to SDG maternal targets."
      ],
      "url": "https://tribune.com.pk/story/maternal-mortality-kpk"
    },
    {
      "title": "Antibiotic Resistance in Pakistan",
      "author": "Dr. Hamza Qadir",
      "qualification": "Microbiologist, PhD",
      "summary": [
        "Self-medication common in urban areas.",
        "Unregulated antibiotics sales.",
        "Rising multidrug-resistant infections.",
        "Hospital-acquired infections spiking.",
        "Strict prescription control needed."
      ],
      "url": "https://www.dawn.com/news/antibiotic-resistance-pakistan"
    },
    {
      "title": "Smoking Trends Among Teenagers",
      "author": "Dr. Shireen Akhtar",
      "qualification": "Addiction Specialist",
      "summary": [
        "Teenage smoking rate rising rapidly.",
        "E-cigarettes gaining popularity.",
        "Risk of early nicotine addiction.",
        "Cigarette ads target young adults.",
        "School anti-smoking programs recommended."
      ],
      "url": "https://tribune.com.pk/story/teen-smoking-pakistan"
    },
  ];
  @override
  Widget build(BuildContext context) {
    final filteredBlogs = blogs
        .where((blog) =>
            blog["title"]!.toLowerCase().contains(_searchText.toLowerCase()) ||
            blog["author"]!.toLowerCase().contains(_searchText.toLowerCase()))
        .toList();

    return Scaffold(
      backgroundColor: Colors.blue[50],
      appBar: AppBar(
        title: const Text('Health Blogs'),
        backgroundColor: Colors.lightBlueAccent,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Search bar
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: "Search blogs by title or author...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onChanged: (value) => setState(() => _searchText = value),
            ),
            const SizedBox(height: 16),
            // Blog list
            Expanded(
              child: ListView.builder(
                itemCount: filteredBlogs.length,
                itemBuilder: (context, index) {
                  final blog = filteredBlogs[index];
                  return _buildBlogCard(blog);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBlogCard(Map<String, dynamic> blog) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.blue.shade100),
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(blog["title"],
              style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue)),
          const SizedBox(height: 6),
          Text("By ${blog["author"]} (${blog["qualification"]})",
              style: const TextStyle(fontSize: 14, color: Colors.black54)),
          const SizedBox(height: 10),
          const Text("Summary:",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          ...blog["summary"]
              .map<Widget>((point) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("• ", style: TextStyle(fontSize: 14)),
                        Expanded(
                          child:
                              Text(point, style: const TextStyle(fontSize: 14)),
                        ),
                      ],
                    ),
                  ))
              .toList(),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerRight,
            child: ElevatedButton(
              onPressed: () async {
                final Uri url = Uri.parse(blog["url"]);
                if (await canLaunchUrl(url)) {
                  await launchUrl(url, mode: LaunchMode.externalApplication);
                }
              },
              child: const Text("Read More"),
            ),
          )
        ],
      ),
    );
  }
}
