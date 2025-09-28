import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerHome extends StatefulWidget {
  const ShimmerHome({super.key});

  @override
  State<ShimmerHome> createState() => _ShimmerHomeState();
}

class _ShimmerHomeState extends State<ShimmerHome> {
  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      enabled: true,
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Column(
        spacing: 15,
        children: [
          SearchBar(),

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              spacing: 15,
              children: [
                ...List.generate(5, (index) {
                  return FilterChip(
                    label: Text("         "),
                    onSelected: (x) {},
                  );
                }),
              ],
            ),
          ),
          Row(
            children: [
              Text(
                "trending",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 40),
              ).tr(),
            ],
          ),
          SingleChildScrollView(
            child: Wrap(
              direction: Axis.horizontal,
              spacing: 18,
              runSpacing: 18,
              children: [
                ...List.generate(8, (generator) {
                  return Container(
                    width: 155,
                    child: Column(
                      spacing: 5,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          width: 150,
                          height: 140,

                          decoration: BoxDecoration(
                            color: Colors.grey,
                            borderRadius: BorderRadius.all(Radius.circular(8)),
                          ),
                        ),
                        Container(width: 120, height: 10, color: Colors.grey),
                        Container(width: 20, height: 10, color: Colors.grey),
                      ],
                    ),
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
