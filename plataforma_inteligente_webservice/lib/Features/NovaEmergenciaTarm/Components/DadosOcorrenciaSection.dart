import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/TextField/TextFieldComponent.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/DropDown/DropDownComponent.dart';
import 'package:plataforma_inteligente_webservice/DesingSystem/Components/CheckboxField/CheckboxFieldComponent.dart';
import 'package:plataforma_inteligente_webservice/Features/NovaEmergenciaTarm/Models/DadosOcorrenciaModel.dart';
import 'package:flutter/services.dart';
import '../NovaEmergenciaTarmViewModel.dart';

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
          style: const TextStyle(
            fontFamily: 'Inter',
            fontSize: 24,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 24),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: TextFieldComponent(
                label: 'Nome do solicitante',
                controller: viewModel.nomeSolicitanteController,
              ),
            ),

            const SizedBox(width: 40),

            Expanded(
              child: TextFieldComponent(
                label: 'Telefone do solicitante *',
                keyboardType: TextInputType.phone,
                inputFormatter: telefoneMask,
                controller: viewModel.telefoneSolicitanteController,
              ),
            ),

            const SizedBox(width: 40),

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

            const SizedBox(width: 40),
            
            Expanded(
              child: viewModel.isAmvImv
                  ? TextFieldComponent(
                      label: 'Quantidade de vítimas',
                      controller: viewModel.quantidadeVitimasController,
                      keyboardType: TextInputType.number,
                      inputFormatter: FilteringTextInputFormatter.digitsOnly,
                    )
                  : const SizedBox(),
            ),

          ],
        ),


        if (viewModel.isAtendimento || viewModel.isAmvImv) ...[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: TextFieldComponent(
                  label: 'Município *',
                  controller: viewModel.municipioController,
                ),
              ),

              const SizedBox(width: 40),

              Expanded(
                child: TextFieldComponent(
                  label: 'Bairro',
                  controller: viewModel.bairroController,
                ),
              ),

              const SizedBox(width: 40),

              Expanded(
                child: TextFieldComponent(
                  label: 'Logradouro *',
                  controller: viewModel.logradouroController,
                ),
              ),

              const SizedBox(width: 40),

              Expanded(
                child: TextFieldComponent(
                  label: 'Número',
                  controller: viewModel.numeroController,
                ),
              ),
            ],
          ),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: TextFieldComponent(
                  label: 'Avenida próxima conhecida',
                  controller: viewModel.avenidaProximaController,
                ),
              ),

              const SizedBox(width: 40),

              Expanded(
                flex: 3,
                child: TextFieldComponent(
                  label:
                      'Ponto de referência da avenida para chegar no endereço',
                  controller: viewModel.pontoReferenciaAvenidaController,
                ),
              ),
            ],
          ),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 4,
                child: TextFieldComponent(
                  label: 'Ponto de referência do local *',
                  controller: viewModel.pontoReferenciaLocalController,
                ),
              ),
            ],
          ),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 4,
                child: TextFieldComponent(
                  label: 'Descrição da ocorrência',
                  maxLines: 4,
                  controller: viewModel.descricaoOcorrenciaController,
                ),
              ),
            ],
          ),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 4,
                child: CheckboxFieldComponent(
                  label: '3S detectado?',
                  items: [
                    CheckboxFieldItem(
                      label: 'Forte valência social',
                    ),
                    CheckboxFieldItem(
                      label: 'Etiologia potencialmente grave',
                    ),
                    CheckboxFieldItem(
                      label: 'Semiologia potencialmente grave',
                    ),
                  ],
                  values: [
                    viewModel.forteValenciaSocial,
                    viewModel.etiologiaPotencialmenteGrave,
                    viewModel.semiologiaPotencialmenteGrave,
                  ],
                  onChanged: (index) {
                    viewModel.alterar3S(index);
                  },
                ),
              ),
            ],
          ),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 2,
                child: DropDownComponent<Apelidos>(
                  key: ValueKey(
                    '${viewModel.tipoLigacao}-${viewModel.apelido}',
                  ),
                  label: 'Apelido *',
                  items: Apelidos.values,
                  itemLabel: (apelido) => apelido.label,
                  value: viewModel.apelido,
                  searchable: true,
                  enabled: !viewModel.isAmvImv,
                  onChanged: (value) {
                    viewModel.alterarApelido(value);
                  },
                ),
              ),

              const SizedBox(width: 40),

              const Expanded(
                child: SizedBox(),
              ),

              const SizedBox(width: 40),

              const Expanded(
                child: SizedBox(),
              ),
            ],
          ),
        ],
      ],
    );
  }
}