import 'package:flutter/material.dart';
import '../services/dog_fact_service.dart';
import '../data_models/dog_fact_model.dart';

class DogFactWidget extends StatelessWidget {
  final DogFactService _service = DogFactService();

  DogFactWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<DogFact>(
      future: _service.fetchDogFacts(),
      builder: (context, snapshot) {
        // Loading state
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        // Error state
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }

        // Data state
        if (snapshot.hasData) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: snapshot.data!.facts
                .map((fact) => Text(
              fact,
              style: const TextStyle(fontSize: 18),
            ))
                .toList(),
          );
        }

        return const Center(child: Text('No data found'));
      },
    );
  }
}