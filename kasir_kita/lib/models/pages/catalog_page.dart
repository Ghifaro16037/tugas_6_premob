import 'package:flutter/material.dart'; 
import 'package:intl/intl.dart'; 
import 'package:qr_flutter/qr_flutter.dart'; 
import '../models/product_model.dart'; 

class CatalogPage extends StatelessWidget { 
    const CatalogPage({super.key}); 
    
    @override 
    Widget build(BuildContext context) { 
        final currency = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0); 
    
        return Scaffold( 
        appBar: AppBar( 
            title: const Text('Daftar Produk'), 
        ), 
        body: ListView.builder( 
            itemCount: storeProducts.length, 
            itemBuilder: (context, index) { 
            final product = storeProducts[index]; 
            return ListTile( 
                leading: QrImage( 
                data: product.code, 
                version: QrVersions.auto, 
                size: 50.0, 
                ), 
                title: Text(product.name), 
                subtitle: Text(currency.format(product.price)), 
            ); 
            }, 
        ), 
        ); 
    } 
    }