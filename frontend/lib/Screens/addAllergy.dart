import 'package:flutter/material.dart';
import '../Services/AllergyService.dart';

class AddAllergy extends StatefulWidget {
  const AddAllergy({super.key});

  @override
  State<AddAllergy> createState() => _AddAllergyState();
}

class _AddAllergyState extends State<AddAllergy> {
  static const Color purple = Color(0xFF49316F);
  static const Color background = Color(0xFFFAF8FC);

  final TextEditingController searchController = TextEditingController();
  final TextEditingController notesController = TextEditingController();

  final List<String> commonAllergens = [
    'Dairy',
    'Eggs',
    'Fish',
    'Gluten',
    'Peanuts',
    'Sesame',
    'Shellfish',
    'Soy',
    'Tree nuts',
  ];

  final Set<String> selectedAllergens = {'Dairy'};

  String severity = 'Severe';

  bool isSaving = false;
  bool isLoading = false;

  @override
  void dispose() {
    searchController.dispose();
    notesController.dispose();
    super.dispose();
  }

  List<String> get filteredAllergens {
    final query = searchController.text.trim().toLowerCase();

    if (query.isEmpty) return commonAllergens;

    return commonAllergens
        .where((name) => name.toLowerCase().contains(query))
        .toList();
  }

  void toggleAllergen(String name) {
    Navigator.pop(context, {
      'name': name,
      'severity': severity,
      'reaction': notesController.text.trim(),
    });
  }

  Future<void> showOtherDialog() async {
    final name = await showDialog<String>(
      context: context,
      builder: (_) => const OtherAllergenDialog(),
    );

    if (name == null || name.trim().isEmpty) return;

    if (!mounted) return;

    Navigator.pop(context, {
      'name': name.trim(),
      'severity': severity,
      'reaction': notesController.text.trim(),
    });
  }

  Future<int> getOrCreateAllergen(String name) async {
    final available = await AllergyService.getAvailableAllergens();

    for (final item in available) {
      final map = Map<String, dynamic>.from(item as Map);

      if ((map['name'] ?? '').toString().toLowerCase() ==
          name.toLowerCase()) {
        return (map['id'] as num).toInt();
      }
    }

    final created = await AllergyService.createAllergen(name: name);

    dynamic id = created['id'];

    if (id == null && created['data'] is Map) {
      id = created['data']['id'];
    }

    if (id != null) {
      return (id as num).toInt();
    }

    // لو الـ API لم يرجع ID، نعيد قراءة القائمة.
    final refreshed = await AllergyService.getAvailableAllergens();

    for (final item in refreshed) {
      final map = Map<String, dynamic>.from(item as Map);

      if ((map['name'] ?? '').toString().toLowerCase() ==
          name.toLowerCase()) {
        return (map['id'] as num).toInt();
      }
    }

    throw Exception('Could not find the created allergen ID: $name');
  }


  Future<void> saveAllergy() async {
    if (isSaving) return;

    if (selectedAllergens.isEmpty) {
      showMessage('Please choose at least one allergen');
      return;
    }

    setState(() => isSaving = true);

    try {
      // تحميل قائمة الحساسية الموجودة مرة واحدة فقط.
      final results = await Future.wait([
        AllergyService.getAvailableAllergens(),
        AllergyService.getAllergies(),
      ]);

      final available = results[0];
      final userAllergies = results[1];

      final existingIds = <int>{};

      for (final item in userAllergies) {
        final map = Map<String, dynamic>.from(item as Map);
        final id = map['allergenId'] ??
            (map['allergen'] is Map ? map['allergen']['id'] : null);

        if (id is num) {
          existingIds.add(id.toInt());
        }
      }

      final selectedIdsToSave = <int>[];

      for (final name in selectedAllergens) {
        int? allergenId;

        // البحث في القائمة المحملة بالفعل.
        for (final item in available) {
          final map = Map<String, dynamic>.from(item as Map);

          if ((map['name'] ?? '').toString().toLowerCase() ==
              name.toLowerCase()) {
            allergenId = (map['id'] as num).toInt();
            break;
          }
        }

        // إنشاء الحساسية لو مش موجودة.
        if (allergenId == null) {
          final created = await AllergyService.createAllergen(
            name: name,
          );

          final rawId = created['id'] ??
              (created['data'] is Map ? created['data']['id'] : null);

          if (rawId is num) {
            allergenId = rawId.toInt();
          } else {
            throw Exception('Could not get ID for $name');
          }
        }

        // عدم تكرار حساسية موجودة بالفعل عند المستخدم.
        if (!existingIds.contains(allergenId)) {
          selectedIdsToSave.add(allergenId);
        }
      }

      if (selectedIdsToSave.isNotEmpty) {
        // حفظ الاختيارات بالتوازي بدل الانتظار لكل طلب.
        await Future.wait(
          selectedIdsToSave.map(
                (id) => AllergyService.addAllergy(
              allergenId: id,
              severity: severity.toUpperCase(),
              reaction: notesController.text.trim(),
            ),
          ),
        );
      }

      if (!mounted) return;

      Navigator.pop(context, true);
    } catch (e) {
      showMessage('Save failed: $e');
    } finally {
      if (mounted) {
        setState(() => isSaving = false);
      }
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

  Widget allergenChip(String name) {
    final selected = selectedAllergens.contains(name);

    return GestureDetector(
      onTap: () => toggleAllergen(name),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: selected ? purple : Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: selected ? purple : const Color(0xFFE8E3ED),
          ),
        ),
        child: Text(
          name,
          style: TextStyle(
            color: selected ? Colors.white : Colors.black87,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget severityOption(String value) {
    final selected = severity == value;

    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => severity = value),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 13),
          decoration: BoxDecoration(
            color: selected ? purple : const Color(0xFFF0ECF5),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Text(
            value,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: selected ? Colors.white : Colors.black54,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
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
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 5),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        height: 38,
                        width: 38,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.arrow_back_ios_new,
                          size: 17,
                          color: purple,
                        ),
                      ),
                    ),
                    const Expanded(
                      child: Text(
                        'Add allergy',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 17,
                          color: purple,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 38),
                  ],
                ),
              ),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(17, 25, 17, 25),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              height: 4,
                              decoration: BoxDecoration(
                                color: purple,
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Container(
                              height: 4,
                              decoration: BoxDecoration(
                                color: purple,
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 9),

                      const Text(
                        'Step 2 of 2',
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.black54,
                        ),
                      ),

                      const SizedBox(height: 8),

                      const Text(
                        'Choose your allergen',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),

                      const SizedBox(height: 16),

                      TextField(
                        controller: searchController,
                        onChanged: (_) => setState(() {}),
                        decoration: InputDecoration(
                          hintText: 'Search allergens',
                          hintStyle: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                          suffixIcon: const Icon(
                            Icons.search,
                            color: Colors.grey,
                            size: 20,
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 14,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),

                      Wrap(
                        spacing: 8,
                        runSpacing: 9,
                        children: [
                          ...filteredAllergens.map(allergenChip),

                          GestureDetector(
                            onTap: showOtherDialog,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(22),
                                border: Border.all(
                                  color: const Color(0xFFE8E3ED),
                                ),
                              ),
                              child: const Text(
                                '+ Other',
                                style: TextStyle(
                                  color: Colors.black87,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 28),

                      const Text(
                        'How severe is it?',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Row(
                        children: [
                          severityOption('Mild'),
                          const SizedBox(width: 4),
                          severityOption('Moderate'),
                          const SizedBox(width: 4),
                          severityOption('Severe'),
                        ],
                      ),

                      const SizedBox(height: 22),

                      const Text(
                        'Notes (optional)',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),

                      const SizedBox(height: 9),

                      TextField(
                        controller: notesController,
                        maxLines: 4,
                        decoration: InputDecoration(
                          hintText: 'e.g. Hives within minutes',
                          hintStyle: const TextStyle(
                            color: Colors.grey,
                            fontSize: 12,
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.all(15),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),

                      const SizedBox(height: 28),

                      SizedBox(
                        height: 49,
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: isSaving ? null : saveAllergy,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: purple,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25),
                            ),
                          ),
                          child: isSaving
                              ? const SizedBox(
                            height: 21,
                            width: 21,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                              : const Text(
                            'Save allergy',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class OtherAllergenDialog extends StatefulWidget {
  const OtherAllergenDialog({super.key});

  @override
  State<OtherAllergenDialog> createState() => _OtherAllergenDialogState();
}

class _OtherAllergenDialogState extends State<OtherAllergenDialog> {
  final TextEditingController controller = TextEditingController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text(
        'Add other allergen',
        style: TextStyle(
          color: Color(0xFF49316F),
          fontWeight: FontWeight.bold,
        ),
      ),
      content: TextField(
        controller: controller,
        autofocus: true,
        decoration: const InputDecoration(
          hintText: 'Enter allergen name',
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF49316F),
          ),
          onPressed: () {
            final value = controller.text.trim();

            if (value.isNotEmpty) {
              Navigator.pop(context, value);
            }
          },
          child: const Text(
            'Add',
            style: TextStyle(color: Colors.white),
          ),
        ),
      ],
    );
  }
}