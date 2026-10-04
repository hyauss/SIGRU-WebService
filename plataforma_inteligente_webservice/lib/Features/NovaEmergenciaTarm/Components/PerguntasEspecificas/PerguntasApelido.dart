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
        return const PerguntasRC1();

      case Apelidos.rc2:
        return const PerguntasRC2();

      case Apelidos.rc3:
        return PerguntasRC3(viewModel: viewModel,);

      case Apelidos.rc4:
        return const PerguntasRC4();

      case Apelidos.rc5:
        return const PerguntasRC5();

      case Apelidos.rc6:
        return const PerguntasRC6();

      case Apelidos.rc7:
        return PerguntasRC7(viewModel: viewModel,);

      case Apelidos.rc8:
        return const PerguntasRC8();

      case Apelidos.rc9:
        return PerguntasRC9(viewModel: viewModel,);

      case Apelidos.rc10:
        return const PerguntasRC10();

      case Apelidos.rc11:
        return PerguntasRC11(viewModel: viewModel);

      case Apelidos.rc12:
        return const PerguntasRC12();

      case Apelidos.rc13:
        return PerguntasRC13(viewModel: viewModel);

      case Apelidos.rc14:
        return PerguntasRC14(viewModel: viewModel);

      case Apelidos.rc15:
        return const PerguntasRC15();

      case Apelidos.rc16:
        return const PerguntasRC16();

      case Apelidos.rc17:
        return const PerguntasRC17();

      case Apelidos.rc18:
        return PerguntasRC18(viewModel: viewModel);

      case Apelidos.rc19:
        return PerguntasRC19(viewModel: viewModel);

      case Apelidos.rc20:
        return const PerguntasRC20();

      case Apelidos.rc21:
        return const PerguntasRC21();

      case Apelidos.rc22:
        return PerguntasRC22(viewModel: viewModel);
      
      case Apelidos.rc23:
        return const PerguntasRC23();

      case Apelidos.rc24:
        return const PerguntasRC24();

      case Apelidos.rc25:
        return const PerguntasRC25();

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
        return const PerguntasRP1();

      case Apelidos.rp2:
        return const PerguntasRP2();

      case Apelidos.rt1:
        return const PerguntasRT1();

      case Apelidos.rt2:
        return const PerguntasRT2();

      case Apelidos.rt3:
        return const PerguntasRT3();

      case Apelidos.rt4:
        return const PerguntasRT4();

      case Apelidos.rt5:
        return PerguntasRT5(viewModel: viewModel);

      case Apelidos.rt6:
        return const PerguntasRT6();

      case Apelidos.rt7:
        return const PerguntasRT7();

      case Apelidos.rt8:
        return const PerguntasRT8();

      case Apelidos.rt9:
        return const PerguntasRT9();

      case Apelidos.rt10:
        return const PerguntasRT10();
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