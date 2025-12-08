import 'package:flutter/material.dart';

class RecommendationCard extends StatelessWidget {
  final String logo;
  final String source;
  final bool verified;
  final String date;
  final String title;
  final String tag;
  final String image;
  final VoidCallback? onTap;

  const RecommendationCard({
    super.key,
    required this.logo,
    required this.source,
    required this.verified,
    required this.date,
    required this.title,
    required this.tag,
    required this.image,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool logoIsNetwork = logo.startsWith('http');
    final bool imageIsNetwork = image.startsWith('http');

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xFFF9FCFE),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment:
              MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius:
                        BorderRadius.circular(8),
                        child: logoIsNetwork
                            ? Image.network(
                          logo,
                          height: 36,
                          width: 36,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error,
                              stackTrace) {
                            return Container(
                              height: 36,
                              width: 36,
                              color: Colors.black,
                              child: const Center(
                                child: Text(
                                  "F",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight:
                                    FontWeight.bold,
                                  ),
                                ),
                              ),
                            );
                          },
                        )
                            : Image.asset(
                          logo,
                          height: 36,
                          width: 36,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error,
                              stackTrace) {
                            return Container(
                              height: 36,
                              width: 36,
                              color: Colors.black,
                              child: const Center(
                                child: Text(
                                  "F",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight:
                                    FontWeight.bold,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    source,
                                    style: const TextStyle(
                                      color: Colors.grey,
                                      fontSize: 16,
                                      fontWeight:
                                      FontWeight.w500,
                                    ),
                                    overflow:
                                    TextOverflow.ellipsis,
                                  ),
                                ),
                                if (verified)
                                  const Padding(
                                    padding:
                                    EdgeInsets.only(left: 4),
                                    child: Icon(
                                      Icons.verified,
                                      size: 18,
                                      color: Colors.blue,
                                    ),
                                  ),
                              ],
                            ),
                            Text(
                              date,
                              style: const TextStyle(
                                color: Colors.grey,
                                fontSize: 13,
                              ),
                              overflow:
                              TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.more_vert,
                    color: Colors.black54),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.blue),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                tag,
                style:
                const TextStyle(color: Colors.blue),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: imageIsNetwork
                  ? Image.network(
                image,
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
              )
                  : Image.asset(
                image,
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
