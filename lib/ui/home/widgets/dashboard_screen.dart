import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Color(0xff272d27),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: .start,
              spacing: 16,
              children: [
                Row(
                  mainAxisAlignment: .spaceBetween,
                  mainAxisSize: .max,
                  children: [
                    Column(
                      mainAxisAlignment: .center,
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          'خوش آمدی،',
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(color: Color(0xff6b756b)),
                        ),
                        Text(
                          'سپهر فکوری',
                          style: Theme.of(context).textTheme.headlineSmall
                              ?.copyWith(color: Color(0xffe8ede8)),
                        ),
                      ],
                    ),
                    CircleAvatar(
                      backgroundColor: Color(0xff2d4a2d),
                      foregroundColor: Color(0xff8a6e2e),
                      radius: 24,
                      child: Text(
                        'س',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: Color(0xff8a6e2e),
                        ),
                      ),
                    ),
                  ],
                ),
                AspectRatio(
                  aspectRatio: 1 / 1,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Color(0xff272d27),
                      borderRadius: .circular(20),
                      border: .all(color: Color(0xff3d443d)),
                    ),
                    margin: .zero,
                    padding: .all(24),
                    child: Column(
                      spacing: 16,
                      children: [
                        Expanded(
                          child: Stack(
                            alignment: .center,
                            children: [
                              AspectRatio(
                                aspectRatio: 1 / 1,
                                child: CircularProgressIndicator(
                                  backgroundColor: Color(0xff2d4a2d),
                                  color: Color(0xffb8963e),
                                  strokeWidth: 16,
                                  strokeCap: .round,
                                  value: 0.58,
                                ),
                              ),
                              Container(
                                margin: .all(16),
                                decoration: BoxDecoration(
                                  color: Color(0xff212621),
                                  shape: .circle,
                                ),
                                child: Center(
                                  child: Column(
                                    mainAxisAlignment: .center,
                                    crossAxisAlignment: .center,
                                    children: [
                                      Text(
                                        '58%',
                                        style: Theme.of(
                                          context,
                                        ).textTheme.headlineLarge,
                                      ),
                                      Text(
                                        'پیشرفت خدمت',
                                        style: Theme.of(context)
                                            .textTheme
                                            .labelLarge
                                            ?.copyWith(
                                              color: Color(0xff6b756b),
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        RichText(
                          textAlign: .center,
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: '216\n',
                                style: Theme.of(context).textTheme.displayMedium
                                    ?.copyWith(
                                      color: Color(0xffe8ede8),
                                      fontWeight: .w700,
                                    ),
                              ),
                              TextSpan(
                                text: 'روز باقی\u200Cمانده',
                                style: Theme.of(context).textTheme.labelLarge
                                    ?.copyWith(color: Color(0xff6b756b)),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Color(0xff272d27),
                      borderRadius: .circular(20),
                      border: .all(color: Color(0xff8a6e2e)),
                    ),
                    margin: .zero,
                    padding: .all(24),
                    child: Column(
                      children: [
                        RichText(
                          textAlign: .center,
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: '216\n',
                                style: Theme.of(context).textTheme.displayMedium
                                    ?.copyWith(
                                      color: Color(0xffe8ede8),
                                      fontWeight: .w700,
                                    ),
                              ),
                              TextSpan(
                                text: 'روز باقی\u200Cمانده',
                                style: Theme.of(context).textTheme.labelLarge
                                    ?.copyWith(color: Color(0xff6b756b)),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Row(
                  spacing: 16,
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Color(0xff272d27),
                          borderRadius: .circular(12),
                          border: .all(color: Color(0xff3d443d)),
                        ),
                        margin: .zero,
                        padding: .all(16),
                        child: Column(
                          children: [
                            RichText(
                              textAlign: .center,
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: '216\n',
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineSmall
                                        ?.copyWith(
                                          color: Color(0xffe8ede8),
                                          fontWeight: .w700,
                                        ),
                                  ),
                                  TextSpan(
                                    text: 'روز گذشته',
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelLarge
                                        ?.copyWith(color: Color(0xff6b756b)),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Color(0xff272d27),
                          borderRadius: .circular(12),
                          border: .all(color: Color(0xff3d443d)),
                        ),
                        margin: .zero,
                        padding: .all(16),
                        child: Column(
                          children: [
                            RichText(
                              textAlign: .center,
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: '19\n',
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineSmall
                                        ?.copyWith(
                                          color: Color(0xffe8ede8),
                                          fontWeight: .w700,
                                        ),
                                  ),
                                  TextSpan(
                                    text: 'ماه باقی\u200Cمانده',
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelLarge
                                        ?.copyWith(color: Color(0xff6b756b)),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Color(0xff272d27),
                          borderRadius: .circular(12),
                          border: .all(color: Color(0xff3d443d)),
                        ),
                        margin: .zero,
                        padding: .all(16),
                        child: Column(
                          children: [
                            RichText(
                              textAlign: .center,
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: '10\n',
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineSmall
                                        ?.copyWith(
                                          color: Color(0xffe8ede8),
                                          fontWeight: .w700,
                                        ),
                                  ),
                                  TextSpan(
                                    text: 'بار گه خوردی',
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelLarge
                                        ?.copyWith(color: Color(0xff6b756b)),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
