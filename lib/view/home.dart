import 'package:flutter/material.dart';
import 'package:sample_api/controller/model.dart';
import 'package:sample_api/service/service.dart';

class CatFactPage extends StatelessWidget {
  const CatFactPage({super.key});

  @override
  Widget build(BuildContext context) {
    final service = CatFactService();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cat Facts',style: TextStyle(fontWeight: FontWeight.bold),),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 58, 58, 54),
      ),
      body: FutureBuilder<List<CatFact>>(
        future: service.fetchCatFacts(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No cat facts found.'));
          }

          final facts = snapshot.data!;

          return ListView.builder(
            itemCount: facts.length,
            itemBuilder: (context, index) {
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(facts[index].fact)
                ),
              );
            },
          );
        },
      ),
    );
  }
}