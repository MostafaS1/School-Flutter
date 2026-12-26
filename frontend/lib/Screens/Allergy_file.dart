import 'package:flutter/material.dart';

import '../Services/AllergyService.dart';
import 'addAllergy.dart';

class Allergy {
  final int id;
  final int allergenId;
  final String name;
  final String details;
  final String level;
  final String category;

  const Allergy({
    required this.id,
    required this.allergenId,
    required this.name,
    required this.details,
    required this.level,
    required this.category,
  });

  factory Allergy.fromJson(Map<String, dynamic> json) {
    final allergen = json['allergen'] is Map
        ? Map<String, dynamic>.from(json['allergen'])
        : <String, dynamic>{};

    final rawSeverity =
    (json['severity'] ?? 'MODERATE').toString().toUpperCase();

    final severity = rawSeverity == 'MILD'
        ? 'Mild'
        : rawSeverity == 'SEVERE'
        ? 'Severe'
        : 'Moderate';

    final rawId = json['id'];
    final rawAllergenId = json['allergenId'] ?? allergen['id'];

    final name = (json['allergenName'] ??
        allergen['name'] ??
        json['name'] ??
        'Unknown')
        .toString();

    final category = (json['category'] ??
        allergen['category'] ??
        guessCategory(name))
        .toString();

    return Allergy(
      id: (rawId as num).toInt(),
      allergenId: (rawAllergenId as num).toInt(),
      name: name,
      details: (json['reaction'] ?? '').toString(),
      level: severity,
      category: category,
    );
  }

  // تستخدم كحل احتياطي للحساسيات القادمة من الباك فقط.
  static String guessCategory(String name) {
    final value = name.toLowerCase();

    const medicines = [
      'penicillin',
      'aspirin',
      'sulfa',
      'ibuprofen',
      'amoxicillin',
      'antibiotic',
      'medicine',
      'drug',
    ];

    const environmental = [
      'dust',
      'pollen',
      'mold',
      'mould',
      'pet dander',
      'grass',
      'latex',
      'cat',
      'dog',
    ];

    if (medicines.any(value.contains)) return 'Medicine';
    if (environmental.any(value.contains)) return 'Environmental';

    return 'Food';
  }
}

class AllergyFile extends StatefulWidget {
  const AllergyFile({super.key});

  @override
  State<AllergyFile> createState() => _AllergyFileState();
}

class _AllergyFileState extends State<AllergyFile> {
  static const Color purple = Color(0xFF49316F);

  final List<String> categories = [
    'Food',
    'Medicine',
    'Environmental',
  ];

  final List<String> commonAllergens = [
    'Eggs',
    'Fish',
    'Gluten',
    'Sesame',
    'Shellfish',
    'Soy',
    'Tree nuts',
  ];

  List<Allergy> allergies = [];

  String selectedCategory = 'Food';

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    if (mounted) {
      setState(() => isLoading = true);
    }

    try {
      final results = await Future.wait([
        AllergyService.getAllergies(),
        AllergyService.getAvailableAllergens(),
      ]);

      final loaded = (results[0] as List).map((item) {
        return Allergy.fromJson(
          Map<String, dynamic>.from(item as Map),
        );
      }).toList();

      if (!mounted) return;

      // الاحتفاظ بالحساسيات المحلية بعد إعادة التحميل.
      final localAllergies =
      allergies.where((allergy) => allergy.id < 0).toList();

      setState(() {
        allergies = [...localAllergies, ...loaded];
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() => isLoading = false);
      showMessage('Could not load allergies: $e');
    }
  }

  void showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: purple,
      ),
    );
  }

  List<Allergy> get currentAllergies {
    return allergies.where((allergy) {
      return allergy.category.toLowerCase() ==
          selectedCategory.toLowerCase();
    }).toList();
  }

  // اختيار تصنيف الحساسية.
  Future<String?> chooseCategory() async {
    return showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text(
            'Choose allergy category',
            style: TextStyle(
              color: purple,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              categoryOption(
                dialogContext,
                'Food',
                Icons.restaurant_outlined,
              ),
              categoryOption(
                dialogContext,
                'Medicine',
                Icons.medication_outlined,
              ),
              categoryOption(
                dialogContext,
                'Environmental',
                Icons.eco_outlined,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget categoryOption(
      BuildContext dialogContext,
      String category,
      IconData icon,
      ) {
    return ListTile(
      leading: Icon(
        icon,
        color: purple,
      ),
      title: Text(category),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 15,
        color: purple,
      ),
      onTap: () {
        Navigator.pop(dialogContext, category);
      },
    );
  }

  // إضافة محلية فورية بدون الاتصال بالباك.
  void addLocalAllergy({
    required String name,
    required String category,
    String severity = 'Moderate',
    String reaction = '',
  }) {
    final cleanName = name.trim();

    if (cleanName.isEmpty) return;

    final exists = allergies.any(
          (e) => e.name.toLowerCase() == cleanName.toLowerCase(),
    );

    if (exists) {
      showMessage('$cleanName already exists');
      return;
    }

    final localId = -DateTime.now().microsecondsSinceEpoch;

    setState(() {
      allergies.insert(
        0,
        Allergy(
          id: localId,
          allergenId: localId,
          name: cleanName,
          details: reaction,
          level: severity,
          category: category,
        ),
      );

      selectedCategory = category;
    });

    showMessage('$cleanName added successfully');
  }

  // الحساسية الموجودة في Common Allergens تصنيفها Food.
  Future<void> addCommonAllergen(String name) async {
    addLocalAllergy(
      name: name,
      category: 'Food',
      severity: 'Moderate',
      reaction: '',
    );
  }

  // فتح شاشة الإضافة ثم اختيار التصنيف.
  Future<void> openAddAllergy() async {
    final result = await Navigator.push<Map<String, dynamic>>(
      context,
      MaterialPageRoute(
        builder: (_) => const AddAllergy(),
      ),
    );

    if (result == null || !mounted) return;

    final name = result['name']?.toString().trim() ?? '';

    if (name.isEmpty) return;

    final category = await chooseCategory();

    if (category == null || !mounted) return;

    addLocalAllergy(
      name: name,
      category: category,
      severity: result['severity']?.toString() ?? 'Moderate',
      reaction: result['reaction']?.toString() ?? '',
    );
  }

  Future<void> deleteAllergy(Allergy allergy) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Delete allergy'),
          content: Text('Delete ${allergy.name}?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text(
                'Delete',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !mounted) return;

    try {
      // المحلي يتحذف من القائمة فقط.
      if (allergy.id < 0) {
        setState(() {
          allergies.removeWhere((e) => e.id == allergy.id);
        });

        showMessage('Allergy deleted successfully');
        return;
      }

      // المحفوظ في الباك يتحذف عن طريق API.
      await AllergyService.deleteAllergy(allergy.id);

      if (!mounted) return;

      setState(() {
        allergies.removeWhere((e) => e.id == allergy.id);
      });

      showMessage('Allergy deleted successfully');
    } catch (e) {
      showMessage('Delete failed: $e');
    }
  }

  Future<void> editAllergy(Allergy allergy) async {
    final result = await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (_) => EditAllergyDialog(allergy: allergy),
    );

    if (result == null || !mounted) return;

    // تعديل الحساسية المحلية بدون API.
    if (allergy.id < 0) {
      setState(() {
        final index = allergies.indexWhere(
              (e) => e.id == allergy.id,
        );

        if (index != -1) {
          allergies[index] = Allergy(
            id: allergy.id,
            allergenId: allergy.allergenId,
            name: allergy.name,
            details: result['reaction'] ?? '',
            level: result['severity'] ?? allergy.level,
            category: allergy.category,
          );
        }
      });

      showMessage('Allergy updated successfully');
      return;
    }

    // تعديل الحساسية المحفوظة في الباك.
    try {
      await AllergyService.updateAllergy(
        id: allergy.id,
        severity: (result['severity'] ?? allergy.level).toUpperCase(),
        reaction: result['reaction'] ?? '',
      );

      if (!mounted) return;

      setState(() {
        final index = allergies.indexWhere(
              (e) => e.id == allergy.id,
        );

        if (index != -1) {
          allergies[index] = Allergy(
            id: allergy.id,
            allergenId: allergy.allergenId,
            name: allergy.name,
            details: result['reaction'] ?? '',
            level: result['severity'] ?? allergy.level,
            category: allergy.category,
          );
        }
      });

      showMessage('Allergy updated successfully');
    } catch (e) {
      showMessage('Update failed: $e');
    }
  }

  Color severityColor(String level) {
    switch (level) {
      case 'Severe':
        return const Color(0xFFD46C79);
      case 'Mild':
        return const Color(0xFF6D9B78);
      default:
        return const Color(0xFFC39A51);
    }
  }

  Widget categoryTabs() {
    return Container(
      height: 38,
      decoration: BoxDecoration(
        color: const Color(0xFFF0ECF5),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Row(
        children: categories.map((category) {
          final selected = selectedCategory == category;

          return Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() => selectedCategory = category);
              },
              child: Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: selected ? purple : Colors.transparent,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Text(
                  category,
                  style: TextStyle(
                    fontSize: 11,
                    color: selected ? Colors.white : Colors.black87,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget allergyCard(Allergy allergy) {
    final color = severityColor(allergy.level);

    return Container(
      margin: const EdgeInsets.only(bottom: 9),
      padding: const EdgeInsets.fromLTRB(12, 11, 11, 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(
          color: const Color(0xFFF0EDF3),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.025),
            blurRadius: 7,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              color: const Color(0xFFF4EFF8),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              allergy.category == 'Medicine'
                  ? Icons.medication_outlined
                  : allergy.category == 'Environmental'
                  ? Icons.eco_outlined
                  : Icons.restaurant_outlined,
              color: purple,
              size: 22,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  allergy.name,
                  style: const TextStyle(
                    color: Colors.black87,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  allergy.details.isEmpty
                      ? 'No reaction notes'
                      : allergy.details,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.black54,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 5),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.14),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  allergy.level,
                  style: TextStyle(
                    color: color,
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GestureDetector(
                    onTap: () => editAllergy(allergy),
                    child: const Padding(
                      padding: EdgeInsets.all(3),
                      child: Text(
                        'Edit',
                        style: TextStyle(
                          color: purple,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () => deleteAllergy(allergy),
                    child: const Padding(
                      padding: EdgeInsets.all(3),
                      child: Icon(
                        Icons.delete_outline,
                        size: 15,
                        color: Colors.redAccent,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget commonChip(String name) {
    final alreadyAdded = allergies.any(
          (e) => e.name.toLowerCase() == name.toLowerCase(),
    );

    return GestureDetector(
      onTap: alreadyAdded ? null : () => addCommonAllergen(name),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 11,
          vertical: 7,
        ),
        decoration: BoxDecoration(
          color: alreadyAdded
              ? const Color(0xFFEDE8F3)
              : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: const Color(0xFFEAE5EF),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              alreadyAdded ? '✓ ' : '+ ',
              style: const TextStyle(
                color: purple,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              name,
              style: const TextStyle(
                color: Colors.black87,
                fontSize: 10,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget bottomNavigation() {
    return Container(
      height: 65,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          bottomItem(Icons.home_outlined, 'Home'),
          bottomItem(Icons.history, 'History'),
          Container(
            height: 43,
            width: 43,
            decoration: const BoxDecoration(
              color: purple,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.qr_code_scanner,
              color: Colors.white,
              size: 22,
            ),
          ),
          bottomItem(
            Icons.health_and_safety_outlined,
            'Allergies',
            selected: true,
          ),
          bottomItem(Icons.person_outline, 'Profile'),
        ],
      ),
    );
  }

  Widget bottomItem(
      IconData icon,
      String title, {
        bool selected = false,
      }) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          icon,
          size: 19,
          color: selected ? purple : Colors.grey,
        ),
        const SizedBox(height: 3),
        Text(
          title,
          style: TextStyle(
            fontSize: 9,
            color: selected ? purple : Colors.grey,
            fontWeight: selected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final visible = currentAllergies;

    return Scaffold(
      backgroundColor: const Color(0xFFFAF8FC),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFF8F5FC),
              Colors.white,
              Color(0xFFFFF4E9),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: RefreshIndicator(
                  color: purple,
                  onRefresh: loadData,
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(15, 17, 15, 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Allergy File',
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 3),
                        const Text(
                          'Everything we check your scans against.',
                          style: TextStyle(
                            fontSize: 9,
                            color: Colors.black45,
                          ),
                        ),
                        const SizedBox(height: 15),
                        categoryTabs(),
                        const SizedBox(height: 12),
                        Text(
                          '${visible.length} TRACKED IN ${selectedCategory.toUpperCase()}',
                          style: const TextStyle(
                            fontSize: 8,
                            color: Colors.black54,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 9),
                        if (isLoading)
                          const Center(
                            child: Padding(
                              padding: EdgeInsets.all(25),
                              child: CircularProgressIndicator(
                                color: purple,
                              ),
                            ),
                          )
                        else if (visible.isEmpty)
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(22),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(17),
                            ),
                            child: const Column(
                              children: [
                                Icon(
                                  Icons.medical_information_outlined,
                                  color: purple,
                                  size: 35,
                                ),
                                SizedBox(height: 8),
                                Text(
                                  'No allergies added yet.',
                                  style: TextStyle(
                                    color: purple,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          )
                        else
                          ...visible.map(allergyCard),
                        if (selectedCategory == 'Food') ...[
                          const SizedBox(height: 10),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: const Color(0xFFEDE7F5),
                              borderRadius: BorderRadius.circular(13),
                            ),
                            child: const Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  Icons.info_outline,
                                  color: purple,
                                  size: 14,
                                ),
                                SizedBox(width: 7),
                                Expanded(
                                  child: Text(
                                    'Barcode scanning checks food products. Medicine and environmental allergens are saved to your file but aren’t scanned.',
                                    style: TextStyle(
                                      color: Color(0xFF62566F),
                                      fontSize: 9,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 13),
                          const Text(
                            'Common allergens',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 9),
                          Wrap(
                            spacing: 7,
                            runSpacing: 7,
                            children: commonAllergens.map(commonChip).toList(),
                          ),
                        ],
                        const SizedBox(height: 20),
                        SizedBox(
                          height: 46,
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: openAddAllergy,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: purple,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25),
                              ),
                            ),
                            child: const Text(
                              '+ Add Allergy',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              bottomNavigation(),
            ],
          ),
        ),
      ),
    );
  }
}

class EditAllergyDialog extends StatefulWidget {
  final Allergy allergy;

  const EditAllergyDialog({
    super.key,
    required this.allergy,
  });

  @override
  State<EditAllergyDialog> createState() => _EditAllergyDialogState();
}

class _EditAllergyDialogState extends State<EditAllergyDialog> {
  static const Color purple = Color(0xFF49316F);

  late final TextEditingController controller;
  late String severity;

  @override
  void initState() {
    super.initState();

    controller = TextEditingController(
      text: widget.allergy.details,
    );

    severity = widget.allergy.level;
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void save() {
    Navigator.pop(context, {
      'severity': severity,
      'reaction': controller.text.trim(),
    });
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text(
        'Edit allergy',
        style: TextStyle(
          color: purple,
          fontWeight: FontWeight.bold,
        ),
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.allergy.name,
              style: const TextStyle(
                color: purple,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            const Text('Severity'),
            const SizedBox(height: 7),
            DropdownButtonFormField<String>(
              initialValue: severity,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: 'Mild',
                  child: Text('Mild'),
                ),
                DropdownMenuItem(
                  value: 'Moderate',
                  child: Text('Moderate'),
                ),
                DropdownMenuItem(
                  value: 'Severe',
                  child: Text('Severe'),
                ),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() => severity = value);
                }
              },
            ),
            const SizedBox(height: 15),
            const Text('Notes'),
            const SizedBox(height: 7),
            TextField(
              controller: controller,
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: 'Describe your reaction...',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: save,
          style: ElevatedButton.styleFrom(
            backgroundColor: purple,
          ),
          child: const Text(
            'Save',
            style: TextStyle(color: Colors.white),
          ),
        ),
      ],
    );
  }
}