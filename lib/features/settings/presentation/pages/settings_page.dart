import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_shop/features/settings/presentation/cubit/theme_cubit.dart';

import '../../../../generated/l10n.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(S.of(context).settingsTitle)),
      body: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, state) {
          return ThemeModeRadioGroup(
            value: state,
            onChanged: (mode) => context.read<ThemeCubit>().setThemeMode(mode),
          );
        },
      ),
    );
  }
}

class ThemeModeRadioGroup extends StatelessWidget {
  final ThemeMode value;
  final ValueChanged<ThemeMode> onChanged;
  const ThemeModeRadioGroup({super.key, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final items = [
      _ThemeOption(label: S.of(context).themeSystem, mode: ThemeMode.system),
      _ThemeOption(label: S.of(context).themeLight, mode: ThemeMode.light),
      _ThemeOption(label: S.of(context).themeDark, mode: ThemeMode.dark),
    ];
    return ListView(
      children: items.map((o) => _OptionTile(option: o, selected: value == o.mode, onChanged: onChanged)).toList(),
    );
  }
}

class _ThemeOption {
  final String label;
  final ThemeMode mode;
  const _ThemeOption({required this.label, required this.mode});
}

class _OptionTile extends StatelessWidget {
  final _ThemeOption option;
  final bool selected;
  final ValueChanged<ThemeMode> onChanged;
  const _OptionTile({required this.option, required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: selected,
      label: option.label,
      value: selected ? 'selected' : 'not selected',
      button: true,
      onTap: () => onChanged(option.mode),
      child: InkWell(
        onTap: () => onChanged(option.mode),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
          child: Row(
            children: [
              _RadioVisual(selected: selected),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  option.label,
                  style: TextStyle(fontWeight: selected ? FontWeight.w600 : FontWeight.w400),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RadioVisual extends StatelessWidget {
  final bool selected;
  const _RadioVisual({required this.selected});
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 24,
      height: 24,
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Theme.of(context).colorScheme.primary, width: 2),
        ),
        alignment: Alignment.center,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          width: selected ? 12 : 0,
          height: selected ? 12 : 0,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: selected ? Theme.of(context).colorScheme.primary : Colors.transparent,
          ),
        ),
      ),
    );
  }
}
