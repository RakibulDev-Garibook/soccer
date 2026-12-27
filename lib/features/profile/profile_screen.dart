import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:socker/common/socker_text_style.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const String _firstName = 'Rakibul';
  static const String _email = 'rakibul@gmail.com';
  static const int _requestsUsed = 12;
  static const int _requestsLimit = 100;

  @override
  Widget build(BuildContext context) {
    final double usageRatio = _requestsLimit > 0
        ? (_requestsUsed / _requestsLimit).clamp(0.0, 1.0)
        : 0.0;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 130,
            width: double.infinity,
            child: Stack(
              fit: StackFit.expand,
              children: [
                SvgPicture.asset(
                  'assets/bg_banner.svg',
                  fit: BoxFit.cover,
                  alignment: Alignment.topCenter,
                ),
                SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Profile Data',
                              style: SockerTextStyle.title.copyWith(
                                color: Colors.white,
                                fontSize: 22,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _InfoRow(
                    icon: Icons.person_outline,
                    label: 'Name',
                    value: '$_firstName',
                  ),
                  Divider(
                    height: 1,
                    thickness: 0.5,
                    color: Colors.grey.shade400,
                  ),
                  const _InfoRow(
                    icon: Icons.email_outlined,
                    label: 'Email',
                    value: _email,
                  ),
                  Divider(
                    height: 1,
                    thickness: 0.5,
                    color: Colors.grey.shade400,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.data_usage_outlined,
                              size: 20,
                              color: Colors.indigo.shade900,
                            ),
                            const SizedBox(width: 12),
                            Text(
                              'Daily Requests',
                              style: SockerTextStyle.title.copyWith(
                                fontSize: 13,
                              ),
                            ),
                            const Spacer(),
                            Text(
                              '$_requestsUsed / $_requestsLimit',
                              style: SockerTextStyle.title.copyWith(
                                fontSize: 13,
                                color: Colors.indigo,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: LinearProgressIndicator(
                            value: usageRatio,
                            minHeight: 8,
                            backgroundColor: Colors.indigo.shade50,
                            color: Colors.indigo,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        iconAlignment: IconAlignment.end,
                        foregroundColor: Colors.redAccent,
                        side: const BorderSide(color: Colors.redAccent),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {},
                      icon: const Icon(Icons.logout_rounded, size: 18),
                      label: Text(
                        'Logout',
                        style: SockerTextStyle.button.copyWith(
                          fontSize: 14,
                          color: Colors.redAccent,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.indigo.shade900),
          const SizedBox(width: 12),
          Text(label, style: SockerTextStyle.title.copyWith(fontSize: 13)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              overflow: TextOverflow.ellipsis,
              style: SockerTextStyle.subtitle.copyWith(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
