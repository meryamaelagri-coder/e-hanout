import 'package:flutter/material.dart';

import '../models/items.dart';
class CartItemDesign extends StatelessWidget {
  final Items? model;
  final int quanNumber;

  const CartItemDesign({
    Key? key,
    this.model,
    required this.quanNumber, required BuildContext context,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        // Handle tap on cart item if needed
      },
      child: Padding(
        padding: EdgeInsets.all(6),
        child: Container(
          height: 165,
          width: MediaQuery.of(context).size.width,
          child: Row(
            children: [
              Image.network(
                model!.thumbnailUrl!,
                width: 100,
                height: 120,
              ),
              const SizedBox(
                width: 6,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    model!.title!,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontFamily: "kiwi",
                    ),
                  ),
                  const SizedBox(
                    height: 1,
                  ),
                  Row(
                    children: [
                      const Text(
                        "x",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          fontFamily: "Acme",
                        ),
                      ),
                      Text(
                        quanNumber.toString(),
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          fontFamily: "Acme",
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      const Text(
                        "Prix",
                        style: TextStyle(fontSize: 16, color: Colors.blue),
                      ),
                      Text(
                        model!.price.toString(),
                        style: const TextStyle(fontSize: 16, color: Colors.blue),
                      ),
                      const Text(
                        "DH",
                        style: TextStyle(fontSize: 16, color: Colors.blue),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}