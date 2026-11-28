import 'package:flutter/material.dart';
import 'package:yatos/core/widgets/static_policy_screen.dart';

// dummy lorem ipsum text — পরে backend/CMS থেকে আসল Safety & Compliance বসবে
const String _loremBody =
    'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do '
    'eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad '
    'minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip '
    'ex ea commodo consequat. Duis aute irure dolor in reprehenderit in '
    'voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur '
    'sint occaecat cupidatat non proident, sunt in culpa qui officia '
    'deserunt mollit anim id est laborum.';

class SafetyComplianceScreen extends StatelessWidget {
  const SafetyComplianceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const StaticPolicyScreen(
      title: 'Safety & Compliance',
      sections: [
        StaticPolicySection(
            heading: 'Lorem ipsum dolor sit amet', body: _loremBody),
        StaticPolicySection(
            heading: 'Lorem ipsum dolor sit amet', body: _loremBody),
        StaticPolicySection(
            heading: 'Lorem ipsum dolor sit amet', body: _loremBody),
      ],
    );
  }
}