import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:niklaar/app/authentication/presentation/screens/create_account.dart';

class SelectCountry extends StatefulWidget {
  const SelectCountry({super.key});

  @override
  State<SelectCountry> createState() => _SelectCountryState();
}

class _SelectCountryState extends State<SelectCountry> {
  final TextEditingController _searchController = TextEditingController();
  Country? _selected;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = GoogleFonts.montserratTextTheme(theme.textTheme);

    final List<Country> countries = CountryService().getAll();

    final List<Country> filtered = countries
        .where((c) => _searchController.text.isEmpty
            ? true
            : c.name
                .toLowerCase()
                .contains(_searchController.text.toLowerCase()))
        .toList();

    Map<String, List<Country>> groupedCountries = {};
    for (var country in filtered) {
      String firstLetter = country.name[0].toUpperCase();
      if (groupedCountries[firstLetter] == null) {
        groupedCountries[firstLetter] = [];
      }
      groupedCountries[firstLetter]!.add(country);
    }

    List<String> sortedKeys = groupedCountries.keys.toList()..sort();

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        centerTitle: true,
        title: SvgPicture.asset(
          'assets/images/logo2.svg',
          height: 24,
        ),
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text('Sign In'),
          ),
          const SizedBox(width: 8),
        ],
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Align(
                alignment: Alignment.center,
                child: Text(
                  'Select your country',
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                    fontSize: 20,
                  ),
                
                ),
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: TextField(
                controller: _searchController,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'Search Country',
                  hintStyle: TextStyle(
                    color: Colors.grey[400],
                    fontSize: 16,
                  ),
                  prefixIcon: Icon(Icons.search, color: Colors.grey[400], size: 20),
                  filled: true,
                  fillColor: const Color(0xFFF8F9FA),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  border: OutlineInputBorder(
                    borderSide: const BorderSide(color: Color(0xFFE9ECEF)),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Color(0xFFE9ECEF)),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: Color(0xFFE9ECEF), width: 1.5),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _calculateTotalItems(sortedKeys, groupedCountries),
                itemBuilder: (context, index) {
                  return _buildItem(index, sortedKeys, groupedCountries, textTheme);
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _selected == null ? null : () {
                    Get.to(() => const CreateAccountScreen());
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF173A6B),
                    disabledBackgroundColor: const Color(0xFFCBD3E1),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('Continue'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  int _calculateTotalItems(List<String> sortedKeys, Map<String, List<Country>> groupedCountries) {
    int total = 0;
    for (String key in sortedKeys) {
      total += 1; // for header
      total += groupedCountries[key]!.length; // for countries
    }
    return total;
  }

  Widget _buildItem(int index, List<String> sortedKeys, Map<String, List<Country>> groupedCountries, TextTheme textTheme) {
    int currentIndex = 0;
    
    for (String key in sortedKeys) {
      if (currentIndex == index) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                key,
                style: GoogleFonts.montserrat(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        );
      }
      currentIndex++;
      
      List<Country> countries = groupedCountries[key]!;
      for (int i = 0; i < countries.length; i++) {
        if (currentIndex == index) {
          final c = countries[i];
          final isSelected = _selected?.countryCode == c.countryCode;
          return Container(
            margin: const EdgeInsets.only(bottom: 2),
            child: ListTile(
              onTap: () => setState(() => _selected = c),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              leading: Container(
                width: 32,
                height: 24,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: Colors.grey[300]!),
                ),
                child: Center(
                  child: Text(
                    c.flagEmoji,
                    style: const TextStyle(fontSize: 18),
                  ),
                ),
              ),
              title: Text(
                c.name,
                style: textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                ),
              ),
              trailing: isSelected
                  ? Container(
                      width: 20,
                      height: 20,
                      decoration: const BoxDecoration(
                        color: Color(0xFF173A6B),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 14,
                      ),
                    )
                  : null,
            ),
          );
        }
        currentIndex++;
      }
    }
    
    return Container();
  }
}