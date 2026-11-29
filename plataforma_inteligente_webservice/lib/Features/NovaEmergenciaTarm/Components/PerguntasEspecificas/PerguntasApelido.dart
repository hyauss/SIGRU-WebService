import 'package:flutter/material.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/DadosOcorrenciaModel.dart';

import '../../NovaEmergenciaTarmViewModel.dart';

import 'RC1/PerguntasRC1.dart';
import 'RC2/PerguntasRC2.dart';
import 'RC3/PerguntasRC3.dart';
import 'RC4/PerguntasRC4.dart';
import 'RC5/PerguntasRC5.dart';
import 'RC6/PerguntasRC6.dart';
import 'RC7/PerguntasRC7.dart';
import 'RC8/PerguntasRC8.dart';
import 'RC9/PerguntasRC9.dart';
import 'RC10/PerguntasRC10.dart';
import 'RC11/PerguntasRC11.dart';
import 'RC12/PerguntasRC12.dart';
import 'RC13/PerguntasRC13.dart';
import 'RC14/PerguntasRC14.dart';
import 'RC15/PerguntasRC15.dart';
import 'RC16/PerguntasRC16.dart';
import 'RC17/PerguntasRC17.dart';
import 'RC18/PerguntasRC18.dart';
import 'RC19/PerguntasRC19.dart';
import 'RC20/PerguntasRC20.dart';
import 'RC21/PerguntasRC21.dart';
import 'RC22/PerguntasRC22.dart';
import 'RC23/PerguntasRC23.dart';
import 'RC24/PerguntasRC24.dart';
import 'RC25/PerguntasRC25.dart';
import 'RO1/PerguntasRO1.dart';
import 'RO2/PerguntasRO2.dart';
import 'RP1/PerguntasRP1.dart';
import 'RP2/PerguntasRP2.dart';
import 'RT1/PerguntasRT1.dart';
import 'RT2/PerguntasRT2.dart';
import 'RT3/PerguntasRT3.dart';
import 'RT4/PerguntasRT4.dart';
import 'RT5/PerguntasRT5.dart';
import 'RT6/PerguntasRT6.dart';
import 'RT7/PerguntasRT7.dart';
import 'RT8/PerguntasRT8.dart';
import 'RT9/PerguntasRT9.dart';
import 'RT10/PerguntasRT10.dart';

class PerguntasApelido extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;

  const PerguntasApelido({
    super.key,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    final apelido = viewModel.apelido;

    if (apelido == null) {
      return const Text(
        '*Você ainda não escolheu um “Apelido” para essa ocorrência',
        style: TextStyle(
          color: Color(0xFF2D2D2D),
        ),
      );
    }

    switch (apelido) {
      case Apelidos.rc1:
        return PerguntasRC1(viewModel: viewModel);

      case Apelidos.rc2:
        return PerguntasRC2(viewModel: viewModel);

      case Apelidos.rc3:
        return PerguntasRC3(viewModel: viewModel,);

      case Apelidos.rc4:
        return PerguntasRC4(viewModel: viewModel);

      case Apelidos.rc5:
        return PerguntasRC5(viewModel: viewModel);

      case Apelidos.rc6:
        return PerguntasRC6(viewModel: viewModel);

      case Apelidos.rc7:
        return PerguntasRC7(viewModel: viewModel,);

      case Apelidos.rc8:
        return PerguntasRC8(viewModel: viewModel);

      case Apelidos.rc9:
        return PerguntasRC9(viewModel: viewModel,);

      case Apelidos.rc10:
        return PerguntasRC10(viewModel: viewModel);

      case Apelidos.rc11:
        return PerguntasRC11(viewModel: viewModel);

      case Apelidos.rc12:
        return PerguntasRC12(viewModel: viewModel);

      case Apelidos.rc13:
        return PerguntasRC13(viewModel: viewModel);

      case Apelidos.rc14:
        return PerguntasRC14(viewModel: viewModel);

      case Apelidos.rc15:
        return PerguntasRC15(viewModel: viewModel);

      case Apelidos.rc16:
        return PerguntasRC16(viewModel: viewModel);

      case Apelidos.rc17:
        return PerguntasRC17(viewModel: viewModel);

      case Apelidos.rc18:
        return PerguntasRC18(viewModel: viewModel);

      case Apelidos.rc19:
        return PerguntasRC19(viewModel: viewModel);

      case Apelidos.rc20:
        return PerguntasRC20(viewModel: viewModel);

      case Apelidos.rc21:
        return PerguntasRC21(viewModel: viewModel);

      case Apelidos.rc22:
        return PerguntasRC22(viewModel: viewModel);
      
      case Apelidos.rc23:
        return PerguntasRC23(viewModel: viewModel);

      case Apelidos.rc24:
        return PerguntasRC24(viewModel: viewModel);

      case Apelidos.rc25:
        return PerguntasRC25(viewModel: viewModel);

      case Apelidos.rm7:
        return _semPerguntas('(RM7) PCR');

      case Apelidos.rm8:
        return _semPerguntas('(RM8) Remoção');

      case Apelidos.rm9:
        return _semPerguntas('(RM9) Maus tratos');

      case Apelidos.ro1:
        return PerguntasRO1(viewModel: viewModel);

      case Apelidos.ro2:
        return PerguntasRO2(viewModel: viewModel);

      case Apelidos.rp1:
        return PerguntasRP1(viewModel: viewModel);

      case Apelidos.rp2:
        return PerguntasRP2(viewModel: viewModel);

      case Apelidos.rt1:
        return PerguntasRT1(viewModel: viewModel);

      case Apelidos.rt2:
        return PerguntasRT2(viewModel: viewModel);

      case Apelidos.rt3:
        return PerguntasRT3(viewModel: viewModel);

      case Apelidos.rt4:
        return PerguntasRT4(viewModel: viewModel);

      case Apelidos.rt5:
        return PerguntasRT5(viewModel: viewModel);

      case Apelidos.rt6:
        return PerguntasRT6(viewModel: viewModel);

      case Apelidos.rt7:
        return PerguntasRT7(viewModel: viewModel);

      case Apelidos.rt8:
        return PerguntasRT8(viewModel: viewModel);

      case Apelidos.rt9:
        return PerguntasRT9(viewModel: viewModel);

      case Apelidos.rt10:
        return PerguntasRT10(viewModel: viewModel);
    }
  }

  Widget _semPerguntas(String apelido) {
    return Text(
      '*Não existem perguntas adicionais para “$apelido”',
      style: const TextStyle(
        color: Color(0xFF2D2D2D),
      ),
    );
  }
}