import 'package:flutter/material.dart';

class DiseaseInfoScreen extends StatefulWidget {
  const DiseaseInfoScreen({super.key});

  @override
  State<DiseaseInfoScreen> createState() => _DiseaseInfoScreen();
}

class _DiseaseInfoScreen extends State<DiseaseInfoScreen> {
  List<Disease> _filtered = _allDiseases;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearch);
  }

  void _onSearch() {
    final q = _searchController.text.toLowerCase();
    setState(() {
      _filtered = _allDiseases
          .where((d) => d.commonName.toLowerCase().contains(q))
          .toList();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[50],
      appBar: AppBar(
        title: const Text('Disease Information',
            style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.lightBlueAccent,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Search bar
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: const [
                  BoxShadow(color: Colors.black12, blurRadius: 4)
                ],
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                controller: _searchController,
                decoration: const InputDecoration(
                  icon: Icon(Icons.search, color: Colors.blue),
                  hintText: 'Search diseases...',
                  border: InputBorder.none,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // List of filtered diseases
            Expanded(
              child: _filtered.isEmpty
                  ? const Center(child: Text('No diseases found.'))
                  : ListView.builder(
                      itemCount: _filtered.length,
                      itemBuilder: (context, i) {
                        final d = _filtered[i];
                        return Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 3,
                          margin: const EdgeInsets.only(bottom: 16),
                          child: ListTile(
                            contentPadding: const EdgeInsets.all(16),
                            leading: CircleAvatar(
                              backgroundColor: Colors.blue.shade100,
                              child:
                                  const Icon(Icons.healing, color: Colors.blue),
                            ),
                            title: Text(
                              d.commonName,
                              style: const TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                            subtitle: Text(
                              d.causes,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            trailing:
                                const Icon(Icons.arrow_forward_ios, size: 16),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => DiseaseDetailPage(disease: d),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class DiseaseDetailPage extends StatelessWidget {
  final Disease disease;
  const DiseaseDetailPage({super.key, required this.disease});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(disease.commonName),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _bulletPoint("Scientific Name: ${disease.scientificName}"),
            _bulletPoint("Causes: ${disease.causes}"),
            _bulletPoint("Medication: ${disease.medication}"),
            _bulletPoint("Prevention: ${disease.prevention}"),
            _bulletPoint("Affected Regions: ${disease.regions}"),
            _bulletPoint("Annual Deaths: ${disease.deaths}"),
          ],
        ),
      ),
    );
  }

  Widget _bulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• ', style: TextStyle(fontSize: 18)),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 16, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}

class Disease {
  final String commonName;
  final String scientificName;
  final String causes;
  final String medication;
  final String prevention;
  final String regions;
  final String deaths;

  const Disease({
    required this.commonName,
    required this.scientificName,
    required this.causes,
    required this.medication,
    required this.prevention,
    required this.regions,
    required this.deaths,
  });
}

const List<Disease> _allDiseases = [
  Disease(
    commonName: "Whooping Cough",
    scientificName: "Bordetella pertussis",
    causes: "Airborne bacteria.",
    medication: "Antibiotics, vaccination.",
    prevention: "DTaP vaccination.",
    regions: "Infant populations with low vaccine coverage.",
    deaths: "Approx. 1,000 deaths/year",
  ),
  Disease(
      commonName: "Malaria",
      scientificName: "Plasmodium spp.",
      causes: "Mosquito-borne parasite.",
      medication: "Antimalarial drugs.",
      prevention: "Mosquito nets, repellents.",
      regions: "Tropical/subtropical areas.",
      deaths: "Over 600,000/year"),
  Disease(
      commonName: "Tuberculosis",
      scientificName: "Mycobacterium tuberculosis",
      causes: "Airborne bacteria.",
      medication: "Antibiotics (6–9 months).",
      prevention: "BCG vaccine.",
      regions: "Developing countries.",
      deaths: "1.3 million/year"),
  Disease(
      commonName: "Dengue Fever",
      scientificName: "Dengue virus",
      causes: "Mosquito bites.",
      medication: "Supportive care.",
      prevention: "Mosquito control.",
      regions: "Asia, Latin America.",
      deaths: "20,000/year"),
  Disease(
      commonName: "COVID-19",
      scientificName: "SARS-CoV-2",
      causes: "Respiratory virus.",
      medication: "Antivirals, vaccines.",
      prevention: "Masks, distancing.",
      regions: "Worldwide.",
      deaths: "6 million+"),
  Disease(
      commonName: "Cholera",
      scientificName: "Vibrio cholerae",
      causes: "Contaminated water/food.",
      medication: "Rehydration, antibiotics.",
      prevention: "Safe water & hygiene.",
      regions: "Africa, Asia.",
      deaths: "21,000–143,000/year"),
  Disease(
      commonName: "Hepatitis B",
      scientificName: "Hepatitis B virus",
      causes: "Blood & body fluids.",
      medication: "Antivirals.",
      prevention: "HBV vaccine.",
      regions: "Global.",
      deaths: "820,000/year"),
  Disease(
      commonName: "Typhoid Fever",
      scientificName: "Salmonella Typhi",
      causes: "Contaminated food/water.",
      medication: "Antibiotics.",
      prevention: "Hygiene & vaccine.",
      regions: "South Asia, Africa.",
      deaths: "128,000–161,000/year"),
  Disease(
      commonName: "Measles",
      scientificName: "Measles virus",
      causes: "Airborne virus.",
      medication: "Supportive care.",
      prevention: "MMR vaccine.",
      regions: "Low-vaccine areas.",
      deaths: "100,000/year"),
  Disease(
      commonName: "Meningitis",
      scientificName: "Neisseria meningitidis (bacterial)",
      causes: "Infection of brain membranes.",
      medication: "Antibiotics/antivirals.",
      prevention: "Vaccination.",
      regions: "Sub-Saharan Africa.",
      deaths: "170,000/year"),
  Disease(
      commonName: "Zika Virus",
      scientificName: "Zika virus",
      causes: "Mosquito bites, sexual transmission.",
      medication: "No specific treatment.",
      prevention: "Mosquito avoidance.",
      regions: "Tropical regions.",
      deaths: "Rare but serious birth defects"),
];
