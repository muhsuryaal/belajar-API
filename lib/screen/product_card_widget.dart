import 'package:flutter/material.dart';
import 'package:test_pi/model/product_home_model.dart' show Datum;

class ProductCardWidget extends StatelessWidget {
  final Datum product;
  const ProductCardWidget({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Harga Jual: Rp.${product.sellingPrice}',
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                      color: Color(0xff6B7582),
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    product.name,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                      color: Color(0xff121417),
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Stock: ${product.productStock} | Terjual: ${product.itemSellCount}',
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                      color: Color(0xff6B7582),
                    ),
                  ),
                ],
              ),
            ),
            Image.network(
              "http://103.186.0.72:8080${product.productImageUrl}",
              width: 119,
              height: 93,
            ),
          ],
        ),
      ),
    );
  }
}
