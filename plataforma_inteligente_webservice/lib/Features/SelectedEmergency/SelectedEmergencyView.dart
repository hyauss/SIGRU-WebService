import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Color/AppColors.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/Paddings/AppPaddings.dart';
import 'package:plataforma_inteligente_webservice/Features/SelectedEmergency/Components/Background.dart';

class SelectedEmergencyView extends StatefulWidget {
  const SelectedEmergencyView({super.key});

  @override
  State<SelectedEmergencyView> createState() => _SelectedEmergencyViewState();
}

class _SelectedEmergencyViewState extends State<SelectedEmergencyView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundWhenPill,
      body: Column(
        children: [
          Padding(
            padding: EdgeInsetsGeometry.only(top: AppPaddings.headerPadding),
            child: Center(
              child: Container(
                width: MediaQuery.of(context).size.width * 0.95,
                height: MediaQuery.of(context).size.height * 0.85,
                child: BackgroundPill(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .stretch,
                    children: [
                      //elementos da view
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
