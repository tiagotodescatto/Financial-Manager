import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import "package:simple_icons/simple_icons.dart";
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
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> { 
  bool isHovered = false;

  Future<void> openGithub() async {
    final uri = Uri.parse('https://github.com/tiagotodescatto');
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: Size(double.maxFinite, 100),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(10),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(40),
              color: Color.fromARGB(255, 15, 15, 15),
              border: Border.all(
                color: Colors.black,
                width: 1
              ),
              boxShadow: [
                BoxShadow(
                  color: Color.fromARGB(255, 100, 100, 100),
                  blurRadius: 12,
                  offset: Offset(10, 10)
                )
              ]
            ),
            padding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Text(
                    'Financial Advisor',
                    style: GoogleFonts.inter(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white, 
                      shadows: <Shadow>[
                        Shadow(
                          color: Colors.white,
                          blurRadius: 5,
                        )
                      ]
                  ),
                ),

                Align(
                  alignment: Alignment.centerRight,
                  child: MouseRegion(
                    onEnter: (context) => setState(() => isHovered = true),
                    onExit: (context) => setState(() => isHovered = false),
                    child: AnimatedScale(
                      scale: isHovered ? 1.4 : 1.0, 
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeOut,
                      child: IconButton(
                        tooltip: 'Check my GitHub out!',
                        onPressed: openGithub, 
                        icon: Icon(
                          SimpleIcons.github,
                          color: Colors.white
                        ),
                      ),
                    ),
                  )
                )
              ],
            )
          ),
        )
      ),

      body: Center(
        child: Container(
          width: 700,
          height: 700,
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(
              color: Colors.black,
              width: 1
            ),
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: Color.fromARGB(255, 100, 100, 100),
                blurRadius: 20
              )
            ]
          ),
        ),
      ),
    );
  }
}