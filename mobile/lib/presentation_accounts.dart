// Shared demonstration accounts requested for the university presentation.
// These are sample profiles, never personal user credentials.
class PresentationAccount {
  final String key, title, subtitle, email, password;
  const PresentationAccount({
    required this.key,
    required this.title,
    required this.subtitle,
    required this.email,
    required this.password,
  });
}

const presentationAccounts = <PresentationAccount>[
  PresentationAccount(
    key: "kuru1",
    title: "Kuru 1",
    subtitle: "Orta hassasiyet",
    email: "demo.kuru1@dermosense.example",
    password: const String.fromEnvironment('DEMO_PASSWORD_1'),
  ),
  PresentationAccount(
    key: "kuru2",
    title: "Kuru 2",
    subtitle: "Orta hassasiyet",
    email: "demo.kuru2@dermosense.example",
    password: const String.fromEnvironment('DEMO_PASSWORD_2'),
  ),
  PresentationAccount(
    key: "yagli",
    title: "Yağlı",
    subtitle: "Hafif hassasiyet",
    email: "demo.yagli@dermosense.example",
    password: const String.fromEnvironment('DEMO_PASSWORD_3'),
  ),
  PresentationAccount(
    key: "karma",
    title: "Karma",
    subtitle: "Hassasiyet yok",
    email: "demo.karma@dermosense.example",
    password: const String.fromEnvironment('DEMO_PASSWORD_4'),
  ),
];
