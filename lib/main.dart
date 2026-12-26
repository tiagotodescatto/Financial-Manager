import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:simple_icons/simple_icons.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const FinancialAdvisorApp());
}

class FinancialAdvisorApp extends StatelessWidget {
  const FinancialAdvisorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Financial Advisor',
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
      theme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF63B3ED),
        textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
      ),
    );
  }
}

// ---------- Plan model ----------

class Allocation {
  const Allocation({
    required this.label,
    required this.percent,
    required this.color,
    required this.icon,
    required this.reason,
  });

  final String label;
  final double percent;
  final Color color;
  final IconData icon;
  final String reason;
}

// Based on the 50/30/20 rule (Elizabeth Warren):
// 50% needs, 30% wants, 20% savings.
const List<Allocation> kAllocations = [
  Allocation(
    label: 'Rent',
    percent: 27,
    color: Color(0xFF63B3ED),
    icon: Icons.home_outlined,
    reason: 'Planners usually cap housing at 30% of income. 25% leaves room.',
  ),
  Allocation(
    label: 'Food',
    percent: 12,
    color: Color(0xFF68D391),
    icon: Icons.restaurant_outlined,
    reason: 'Groceries and everyday meals.',
  ),
  Allocation(
    label: 'Other essentials',
    percent: 11,
    color: Color(0xFF4FD1C5),
    icon: Icons.receipt_long_outlined,
    reason: 'Transport, health, bills, and other mandatory expenses.',
  ),
  Allocation(
    label: 'Leisure',
    percent: 25,
    color: Color(0xFFF687B3),
    icon: Icons.celebration_outlined,
    reason: 'Wants: dining out, travel, subscriptions, and hobbies.',
  ),
  Allocation(
    label: 'Investments',
    percent: 20,
    color: Color(0xFFB794F4),
    icon: Icons.trending_up,
    reason: 'Long-term growth. Part of the 20% savings share.',
  ),
  Allocation(
    label: 'Emergency fund',
    percent: 5,
    color: Color(0xFFF6AD55),
    icon: Icons.shield_outlined,
    reason: 'Builds toward 3 to 6 months of expenses. Part of the 20% share.',
  ),
];

// ---------- Utilities ----------

const TextStyle _titleStyle = TextStyle(
  fontSize: 26,
  fontWeight: FontWeight.bold,
  color: Colors.white,
);

// Accepts "5000", "5000.50", and "5.000.50"
double? parseIncome(String text) {
  final normalized = text.trim().replaceAll(',', '');
  if (normalized.isEmpty) return null;

  final value = double.tryParse(normalized);
  if (value == null || value <= 0) return null;
  return value;
}

// Formats as $5,000.50
String formatMoney(double value) {
  final cents = (value * 100).round();
  final dollars = (cents ~/ 100).toString();
  final centsPart = (cents % 100).toString().padLeft(2, '0');

  final buffer = StringBuffer();
  for (int i = 0; i < dollars.length; i++) {
    if (i > 0 && (dollars.length - i) % 3 == 0) buffer.write(',');
    buffer.write(dollars[i]);
  }
  return '\$${buffer.toString()}.$centsPart';
}

Widget _badge(IconData icon) {
  return Container(
    width: 52,
    height: 52,
    decoration: BoxDecoration(
      color: const Color(0xFF63B3ED).withValues(alpha: 0.15),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Icon(icon, color: const Color(0xFF63B3ED)),
  );
}

Widget _card({required Key key, required Widget child}) {
  return Container(
    key: key,
    padding: const EdgeInsets.all(32),
    decoration: BoxDecoration(
      color: const Color(0xFF181B26),
      borderRadius: BorderRadius.circular(24),
      border: Border.all(color: const Color(0xFF2A2F3F)),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.35),
          blurRadius: 30,
          offset: const Offset(0, 12),
        ),
      ],
    ),
    child: child,
  );
}

// ---------- Screen ----------

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController incomeController = TextEditingController();
  bool isHovered = false;
  bool showResult = false;
  double income = 0;

  @override
  void dispose() {
    incomeController.dispose();
    super.dispose();
  }

  Future<void> openGithub() async {
    final uri = Uri.parse('https://github.com/tiagotodescatto');
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  void calculate() {
    final value = parseIncome(incomeController.text);

    if (value == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid net salary.')),
      );
      return;
    }

    setState(() {
      income = value;
      showResult = true;
    });
  }

  void backToInput() {
    setState(() => showResult = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'Financial Advisor',
          style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: MouseRegion(
              onEnter: (_) => setState(() => isHovered = true),
              onExit: (_) => setState(() => isHovered = false),
              child: AnimatedScale(
                scale: isHovered ? 1.2 : 1.0,
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeOut,
                child: IconButton(
                  tooltip: 'Check my GitHub out!',
                  onPressed: openGithub,
                  icon: Icon(SimpleIcons.github),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 350),
              switchInCurve: Curves.easeOut,
              switchOutCurve: Curves.easeIn,
              child: showResult ? buildResult() : buildInput(),
            ),
          ),
        ),
      ),
    );
  }

  // State 1: salary input
  Widget buildInput() {
    return _card(
      key: const ValueKey('input'),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _badge(Icons.account_balance_wallet_outlined),
          const SizedBox(height: 20),
          const Text("Let's build your plan", style: _titleStyle),
          const SizedBox(height: 8),
          const Text(
            'Enter your monthly net salary: the amount that actually reaches '
            'your account after deductions.',
            style: TextStyle(color: Colors.white60, height: 1.4),
          ),
          const SizedBox(height: 28),
          TextField(
            controller: incomeController,
            autofocus: true,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
            ],
            onSubmitted: (_) => calculate(),
            style: const TextStyle(fontSize: 22),
            decoration: InputDecoration(
              prefixText: '\$ ',
              labelText: 'Monthly net salary',
              filled: true,
              fillColor: Colors.white.withValues(alpha: 0.05),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: FilledButton(
              onPressed: calculate,
              style: FilledButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text(
                'Calculate plan',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // State 2: result
  Widget buildResult() {
    return _card(
      key: const ValueKey('result'),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconButton(
                tooltip: 'Back',
                onPressed: backToInput,
                icon: const Icon(Icons.arrow_back),
              ),
              const SizedBox(width: 8),
              const Text('Your monthly plan', style: _titleStyle),
            ],
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.only(left: 4),
            child: Text(
              'Based on ${formatMoney(income)} net monthly salary',
              style: const TextStyle(color: Colors.white60),
            ),
          ),
          const SizedBox(height: 24),

          // Bar showing the share of each category
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Row(
              children: [
                for (final a in kAllocations)
                  Expanded(
                    flex: a.percent.round(),
                    child: Container(height: 14, color: a.color),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          for (final a in kAllocations) ...[
            _allocationTile(a),
            if (a != kAllocations.last)
              const Divider(color: Color(0xFF2A2F3F), height: 1),
          ],

          const SizedBox(height: 20),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.04),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text(
              'These percentages are general guidelines, not personalized advice. '
              'High debt, variable income, or rent above the recommended range '
              'call for a tailored plan.',
              style: TextStyle(
                color: Colors.white54,
                fontSize: 12,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _allocationTile(Allocation a) {
    final value = income * a.percent / 100;
    formatMoney(value);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: a.color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(a.icon, color: a.color),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  a.label,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  a.reason,
                  style: const TextStyle(fontSize: 12, color: Colors.white54),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                formatMoney(value),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text(
                '${a.percent.toStringAsFixed(0)}%',
                style: TextStyle(color: a.color, fontSize: 13),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
