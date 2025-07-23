import 'package:e_commerce_test/data/fake_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'app.dart';
import 'bloc/product_bloc.dart';

void main() {
  runApp(
    BlocProvider(
      create: (_) => ProductBloc(FakeData.products),
      child: const App(),
    ),
  );
}
