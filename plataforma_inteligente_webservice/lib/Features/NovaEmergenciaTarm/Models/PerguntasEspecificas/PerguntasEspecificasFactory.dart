import '../DadosOcorrenciaModel.dart';

import 'PerguntasEspecificasModel.dart';

import 'RC1Model.dart';
import 'RC2Model.dart';
import 'RC3Model.dart';
import 'RC4Model.dart';
import 'RC5Model.dart';
import 'RC6Model.dart';
import 'RC7Model.dart';
import 'RC8Model.dart';
import 'RC9Model.dart';
import 'RC10Model.dart';
import 'RC11Model.dart';
import 'RC12Model.dart';
import 'RC13Model.dart';
import 'RC14Model.dart';
import 'RC15Model.dart';
import 'RC16Model.dart';
import 'RC17Model.dart';
import 'RC18Model.dart';
import 'RC19Model.dart';
import 'RC20Model.dart';
import 'RC21Model.dart';
import 'RC22Model.dart';
import 'RC23Model.dart';
import 'RC24Model.dart';
import 'RC25Model.dart';

import 'RO1Model.dart';
import 'RO2Model.dart';

import 'RP1Model.dart';
import 'RP2Model.dart';

import 'RT1Model.dart';
import 'RT2Model.dart';
import 'RT3Model.dart';
import 'RT4Model.dart';
import 'RT5Model.dart';
import 'RT6Model.dart';
import 'RT7Model.dart';
import 'RT8Model.dart';
import 'RT9Model.dart';
import 'RT10Model.dart';

class PerguntasEspecificasFactory {
  static PerguntasEspecificasModel? fromMap(
    Apelidos? apelido,
    Map<String, dynamic> respostas,
  ) {
    switch (apelido) {
      case Apelidos.rc1:
        return RC1Model.fromMap(respostas);
      case Apelidos.rc2:
        return RC2Model.fromMap(respostas);
      case Apelidos.rc3:
        return RC3Model.fromMap(respostas);
      case Apelidos.rc4:
        return RC4Model.fromMap(respostas);
      case Apelidos.rc5:
        return RC5Model.fromMap(respostas);
      case Apelidos.rc6:
        return RC6Model.fromMap(respostas);
      case Apelidos.rc7:
        return RC7Model.fromMap(respostas);
      case Apelidos.rc8:
        return RC8Model.fromMap(respostas);
      case Apelidos.rc9:
        return RC9Model.fromMap(respostas);
      case Apelidos.rc10:
        return RC10Model.fromMap(respostas);
      case Apelidos.rc11:
        return RC11Model.fromMap(respostas);
      case Apelidos.rc12:
        return RC12Model.fromMap(respostas);
      case Apelidos.rc13:
        return RC13Model.fromMap(respostas);
      case Apelidos.rc14:
        return RC14Model.fromMap(respostas);
      case Apelidos.rc15:
        return RC15Model.fromMap(respostas);
      case Apelidos.rc16:
        return RC16Model.fromMap(respostas);
      case Apelidos.rc17:
        return RC17Model.fromMap(respostas);
      case Apelidos.rc18:
        return RC18Model.fromMap(respostas);
      case Apelidos.rc19:
        return RC19Model.fromMap(respostas);
      case Apelidos.rc20:
        return RC20Model.fromMap(respostas);
      case Apelidos.rc21:
        return RC21Model.fromMap(respostas);
      case Apelidos.rc22:
        return RC22Model.fromMap(respostas);
      case Apelidos.rc23:
        return RC23Model.fromMap(respostas);
      case Apelidos.rc24:
        return RC24Model.fromMap(respostas);
      case Apelidos.rc25:
        return RC25Model.fromMap(respostas);

      case Apelidos.ro1:
        return RO1Model.fromMap(respostas);
      case Apelidos.ro2:
        return RO2Model.fromMap(respostas);

      case Apelidos.rp1:
        return RP1Model.fromMap(respostas);
      case Apelidos.rp2:
        return RP2Model.fromMap(respostas);

      case Apelidos.rt1:
        return RT1Model.fromMap(respostas);
      case Apelidos.rt2:
        return RT2Model.fromMap(respostas);
      case Apelidos.rt3:
        return RT3Model.fromMap(respostas);
      case Apelidos.rt4:
        return RT4Model.fromMap(respostas);
      case Apelidos.rt5:
        return RT5Model.fromMap(respostas);
      case Apelidos.rt6:
        return RT6Model.fromMap(respostas);
      case Apelidos.rt7:
        return RT7Model.fromMap(respostas);
      case Apelidos.rt8:
        return RT8Model.fromMap(respostas);
      case Apelidos.rt9:
        return RT9Model.fromMap(respostas);
      case Apelidos.rt10:
        return RT10Model.fromMap(respostas);

      case Apelidos.rm7:
      case Apelidos.rm8:
      case Apelidos.rm9:
      case null:
        return null;
    }
  }
}