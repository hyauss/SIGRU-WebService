import 'package:flutter/material.dart';

class DropDownComponent<T extends Object> extends StatelessWidget {
  final String label;
  final List<T> items;
  final String Function(T item) itemLabel;
  final T? value;
  final ValueChanged<T?>? onChanged;
  final bool searchable;
  final bool enabled;

  const DropDownComponent({
    super.key,
    required this.label,
    required this.items,
    required this.itemLabel,
    this.value,
    this.onChanged,
    this.searchable = false,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              fontFamily: 'Inter',
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 8),

          searchable
              ? _buildSearchableDropdown()
              : _buildDropdown(),
        ],
      ),
    );
  }

  Widget _buildDropdown() {
    return SizedBox(
      height: 40,
      child: DropdownButtonFormField<T>(
        value: value,
        isExpanded: true,
        items: items
            .map(
                (item) => DropdownMenuItem<T>(
                    value: item,
                    child: Text(
                        itemLabel(item),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 14,
                        ),
                    ),
                ),
            )
            .toList(),
        onChanged: enabled ? onChanged : null,
        decoration: _inputDecoration(),
    ),
    );
  }

  Widget _buildSearchableDropdown() {
    return Autocomplete<T>(
      initialValue: value != null
          ? TextEditingValue(text: itemLabel(value as T))
          : null,

      displayStringForOption: itemLabel,

      optionsBuilder: (TextEditingValue textEditingValue) {
        final query = textEditingValue.text.toLowerCase();

        // Campo vazio -> mostra tudo
        if (query.isEmpty) {
          return items;
        }

        // O texto atual é exatamente o item já selecionado -> mostra tudo
        if (value != null &&
            query == itemLabel(value as T).toLowerCase()) {
          return items;
        }

        // Usuário está digitando -> filtra
        return items.where(
          (item) => itemLabel(item).toLowerCase().contains(query),
        );
      },

      onSelected: (T selection) {
        onChanged?.call(selection);
      },

      fieldViewBuilder: (
        context,
        textEditingController,
        focusNode,
        onFieldSubmitted,
      ) {
        return SizedBox(
          height: 40,
          child: TextField(
            controller: textEditingController,
            focusNode: focusNode,

            // Bloqueia o campo
            enabled: enabled,

            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 14,
              color: enabled
                  ? const Color(0xFF2D2D2D)
                  : const Color(0xFF666666),
            ),

            decoration: _inputDecoration().copyWith(
              suffixIcon: IconButton(
                icon: Icon(
                  Icons.arrow_drop_down,
                  size: 24,
                  color: enabled
                      ? const Color(0xFF2D2D2D)
                      : const Color(0xFF666666),
                ),

                // Bloqueia a seta também
                onPressed: enabled
                    ? () {
                        focusNode.requestFocus();

                        final textoAtual =
                            textEditingController.text;

                        textEditingController.clear();

                        WidgetsBinding.instance
                            .addPostFrameCallback((_) {
                          if (textEditingController.text.isEmpty) {
                            textEditingController.text =
                                textoAtual;

                            textEditingController.selection =
                                TextSelection.collapsed(
                              offset: textoAtual.length,
                            );
                          }
                        });
                      }
                    : null,
              ),
            ),
          ),
        );
      },

      optionsViewBuilder: (
        context,
        onSelected,
        options,
      ) {
        return Align(
          alignment: Alignment.topLeft,
          child: Material(
            color: Colors.white,
            elevation: 0,
            borderRadius: BorderRadius.circular(5),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(
                  color: const Color(0xFFD8DADC),
                ),
                borderRadius: BorderRadius.circular(5),
              ),
              constraints: const BoxConstraints(
                maxHeight: 300,
              ),
              child: ListView.builder(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                itemCount: options.length,
                itemBuilder: (context, index) {
                  final option = options.elementAt(index);

                  return InkWell(
                    onTap: () {
                      onSelected(option);
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 8,
                      ),
                      child: Text(
                        itemLabel(option),
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 14,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }

  InputDecoration _inputDecoration() {
    return InputDecoration(
      filled: true,
      fillColor: enabled
          ? Colors.white
          : const Color(0xFFD1CFCF),

      contentPadding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 8,
      ),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(5),
        borderSide: const BorderSide(
          color: Color(0xFFD8DADC),
        ),
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(5),
        borderSide: const BorderSide(
          color: Color(0xFFD8DADC),
        ),
      ),

      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(5),
        borderSide: const BorderSide(
          color: Color(0xFFD8DADC),
        ),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(5),
        borderSide: const BorderSide(
          color: Color(0xFFD8DADC),
        ),
      ),

      isDense: true,
    );
  }
}