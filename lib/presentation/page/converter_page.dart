import 'package:currency_converter_app/presentation/notifier/currency_notifier.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ConverterPage extends StatelessWidget {
  const ConverterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: const SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 200),
            child: ConverterCurrency(),
          ),
        ),
      ),
    );
  }
}

class ConverterCurrency extends StatelessWidget {
  const ConverterCurrency({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.all(
          Radius.circular(25),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 50),
      child: ChangeNotifierProvider(
        create: (context) => CurrencyNotifier(),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InputSection(),
            SizedBox(height: 20),
            SelectedSection(),
            SizedBox(height: 30),
            ResultSection(),
            SizedBox(height: 35),
            ButtonSection(),
          ],
        ),
      ),
    );
  }
}

class InputSection extends StatelessWidget {
  const InputSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Enter Amount',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        TextField(
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
          ),
          onChanged: (String? value) =>
              Provider.of<CurrencyNotifier>(context, listen: false).value =
                  int.tryParse(value!),
        ),
      ],
    );
  }
}

class SelectedSection extends StatelessWidget {
  static const list = ['EUR', 'PLN', 'CAD', 'UAH'];

  const SelectedSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'To',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        DropdownMenu<String>(
          initialSelection: list.first,
          onSelected: (value) =>
              Provider.of<CurrencyNotifier>(context, listen: false)
                  .currentCurrency = value,
          dropdownMenuEntries:
              list.map<DropdownMenuEntry<String>>((String value) {
            return DropdownMenuEntry<String>(value: value, label: value);
          }).toList(),
        ),
      ],
    );
  }
}

class ResultSection extends StatelessWidget {
  const ResultSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CurrencyNotifier>(builder: (context, value, child) {
      return Text(
        value.result ?? '0',
        style: Theme.of(context).textTheme.bodyMedium,
      );
    });
  }
}

class ButtonSection extends StatelessWidget {
  const ButtonSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: Provider.of<CurrencyNotifier>(context, listen: false)
            .calculateCurrency,
        style: const ButtonStyle(
          backgroundColor: WidgetStatePropertyAll(Color(0xFF675AFE)),
          foregroundColor: WidgetStatePropertyAll(Colors.white),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.all(
                Radius.circular(10),
              ),
            ),
          ),
        ),
        child: const Text('Get Exchange Rate'),
      ),
    );
  }
}
