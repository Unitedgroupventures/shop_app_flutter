import 'package:flutter/material.dart';
import 'package:shop_app_flutter/global_variables.dart';
import 'package:shop_app_flutter/widgets/product_card.dart';
import 'package:shop_app_flutter/pages/product_details_page.dart';

class ProductList extends StatefulWidget {
  const ProductList({super.key});

  @override
  State<ProductList> createState() => _ProductListState();
}

class _ProductListState extends State<ProductList> {
  final List<String> filters = const [
    'All',
    'Neo',
    'Nike',
    'Adidas',
    'Puma',
    'New Balance',
    'Converse',
  ];

  late String selectedFilter;

  @override
  void initState() {
    super.initState();
    selectedFilter = filters[0];
  }

  @override
  Widget build(BuildContext context) {
    const border = OutlineInputBorder(
      borderSide: BorderSide(color: Color.fromRGBO(225, 225, 225, 1)),
      borderRadius: BorderRadius.horizontal(left: Radius.circular(50)),
    );

    // This is the logic.
    final filteredProducts = selectedFilter == 'All'
        ? products
        : products.where((product) {
            return product['company'] == selectedFilter;
          }).toList();

    return SafeArea(
      child: Column(
        children: <Widget>[
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Text(
                  selectedFilter == 'All'
                      ? 'Neo Shoes\nCollection'
                      : '$selectedFilter shoes \nNeo\'s Collection',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              const Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search',
                    prefixIcon: Icon(Icons.search),
                    border: border,
                    enabledBorder: border,
                    focusedBorder: border,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 120,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: filters.length,
              itemBuilder: (context, index) {
                final filter = filters[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedFilter = filter;
                      });
                    },
                    child: Chip(
                      backgroundColor: selectedFilter == filter
                          ? Theme.of(context).colorScheme.primary
                          : const Color.fromRGBO(245, 247, 249, 1),
                      side: const BorderSide(
                        color: Color.fromRGBO(245, 247, 249, 1),
                      ),
                      label: Text(
                        filter,
                        style: const TextStyle(fontSize: 16.0),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20.0,
                        vertical: 15.0,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30.0),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth > 1080) {
                  return GridView.builder(
                    itemCount: filteredProducts.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      // childAspectRatio: 1,
                    ),
                    itemBuilder: (context, index) {
                      final product = products[index];

                      return GestureDetector(
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) {
                                return ProductDetailsPage(product: product);
                              },
                            ),
                          );
                        },
                        child: ProductCard(
                          title: product['title'] as String,
                          price: product['price'] as double,
                          image: (product['imageUrl'] as List<String>)[0],
                          backgroundColor: index.isEven
                              ? const Color.fromRGBO(216, 240, 253, 8)
                              : const Color.fromRGBO(245, 247, 249, 1),
                        ),
                      );
                    },
                  );
                } else {
                  return ListView.builder(
                    itemCount: filteredProducts.length,
                    itemBuilder: (context, index) {
                      final product = filteredProducts[index];

                      return GestureDetector(
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) {
                                return ProductDetailsPage(product: product);
                              },
                            ),
                          );
                        },
                        child: ProductCard(
                          title: product['title'] as String,
                          price: product['price'] as double,
                          image: (product['imageUrl'] as List<String>)[0],
                          backgroundColor: index.isEven
                              ? const Color.fromRGBO(216, 240, 253, 8)
                              : const Color.fromRGBO(245, 247, 249, 1),
                        ),
                      );
                    },
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}







///* OLD CODE
// import 'package:flutter/material.dart';
// import 'package:shop_app_flutter/global_variables.dart';
// import 'package:shop_app_flutter/product_card.dart';
// import 'package:shop_app_flutter/product_details_page.dart';

// class ProductList extends StatefulWidget {
//   const ProductList({super.key});

//   @override
//   State<ProductList> createState() => _ProductListState();
// }

// class _ProductListState extends State<ProductList> {
//   final List<String> filters = const [
//     'All',
//     'Neo',
//     'Nike',
//     'Adidas',
//     'Puma',
//     'New Balance',
//     'Converse',
//   ];

//   late String selectedFilter;

//   @override
//   void initState() {
//     super.initState();
//     selectedFilter = filters[0];
//   }

//   @override
//   Widget build(BuildContext context) {
//     const border = OutlineInputBorder(
//       borderSide: BorderSide(color: Color.fromRGBO(225, 225, 225, 1)),
//       borderRadius: BorderRadius.horizontal(left: Radius.circular(50)),
//     );

//     final filteredProducts = selectedFilter == 'All'
//         ? products // If 'All' is selected, show all products
//         : products.where((product) {
//             // Otherwise, filter the list by the 'company' key.
//             // Assuming your product map has a 'company' key with the brand name.
//             return product['company'] == selectedFilter;
//           }).toList();

//     return SafeArea(
//       child: Column(
//         children: <Widget>[
//           Row(
//             children: [
//               Padding(
//                 padding: const EdgeInsets.all(20.0),
//                 child: Text(
//                   'Neo Shoes\nCollection',
//                   style: Theme.of(context).textTheme.titleLarge,
//                 ),
//               ),
//               Expanded(
//                 child: TextField(
//                   decoration: InputDecoration(
//                     hintText: 'Search',
//                     prefixIcon: Icon(Icons.search),
//                     border: border,
//                     enabledBorder: border,
//                     focusedBorder: border,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           SizedBox(
//             height: 120,
//             child: ListView.builder(
//               scrollDirection: Axis.horizontal,
//               itemCount: filters.length,
//               itemBuilder: (context, index) {
//                 final filter = filters[index];
//                 return Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 8.0),
//                   child: GestureDetector(
//                     onTap: () {
//                       setState(() {
//                         selectedFilter = filter;
//                       });
//                     },
//                     child: Chip(
//                       backgroundColor: selectedFilter == filter
//                           ? Theme.of(context).colorScheme.primary
//                           : Color.fromRGBO(245, 247, 249, 1),
//                       side: BorderSide(color: Color.fromRGBO(245, 247, 249, 1)),
//                       label: Text(filter, style: TextStyle(fontSize: 16.0)),
//                       padding: EdgeInsets.symmetric(
//                         horizontal: 20.0,
//                         vertical: 15.0,
//                       ),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(30.0),
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//           Expanded(
//             child: ListView.builder(
//               itemCount: filteredProducts.length,
//               itemBuilder: (context, index) {
//                 final product = filteredProducts[index];

//                 return GestureDetector(
//                   onTap: () {
//                     Navigator.of(context).push(
//                       MaterialPageRoute(
//                         builder: (context) {
//                           return ProductDetailsPage(product: product);
//                         },
//                       ),
//                     );
//                   },
//                   child: ProductCard(
//                     title: product['title'] as String,
//                     price: product['price'] as double,
//                     image: product['imageUrl'] as String,
//                     backgroundColor: index.isEven
//                         ? const Color.fromRGBO(216, 240, 253, 8)
//                         : const Color.fromRGBO(245, 247, 249, 1),
//                   ),
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }