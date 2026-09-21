import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/TextField/TextFieldComponent.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/DropDown/DropDownComponent.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/DadosOcorrenciaModel.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/NovaEmergenciaTarmViewModel.dart';

class DadosOcorrenciaSection extends StatelessWidget {
  final NovaEmergenciaTarmViewModel viewModel;

  const DadosOcorrenciaSection({
    super.key,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    final telefoneMask = MaskTextInputFormatter(
      mask: '(##) #####-####',
      filter: {
        '#': RegExp(r'[0-9]'),
      },
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Dados da ocorrência',
          style: Theme.of(context).textTheme.titleLarge,
        ),

        const SizedBox(height: 24),

      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: TextFieldComponent(
              label: 'Nome do solicitante',
            ),
          ),

          const SizedBox(width: 16),

          Expanded(
            child: TextFieldComponent(
              label: 'Telefone do solicitante *',
              keyboardType: TextInputType.phone,
              inputFormatter: telefoneMask,
            ),
          ),

          const SizedBox(width: 16),

          Expanded(
            child: DropDownComponent<TipoLigacao>(
              label: 'Tipo da ligação *',
              items: TipoLigacao.values,
              itemLabel: (type) => type.label,
              value: viewModel.tipoLigacao,
              onChanged: (value) {
                viewModel.alterarTipoLigacao(value);
              },
            ),
          ),
        ],
      ),

      const SizedBox(height: 16),

        // Próximos campos aqui.
      ],
    );
  }
}