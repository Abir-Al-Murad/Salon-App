import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../common/widgets/async_state_view.dart';
import '../../domain/entities/hair_style.dart';
import '../../domain/entities/service_type.dart';
import '../providers/service_details_provider.dart';

class ServiceDetailsScreen extends ConsumerStatefulWidget {
  const ServiceDetailsScreen({
    super.key,
    required this.serviceId,
    required this.serviceType,
  });
  final String serviceId;
  final String serviceType;

  @override
  ConsumerState<ServiceDetailsScreen> createState() =>
      _ServiceDetailsScreenState();
}

class _ServiceDetailsScreenState extends ConsumerState<ServiceDetailsScreen> {
  final _notes = TextEditingController();

  @override
  void dispose() {
    _notes.dispose();
    super.dispose();
  }

  ServiceType get _type => ServiceType.parse(widget.serviceType);

  bool _canContinue(String? selectedStyle) {
    if (_type != ServiceType.haircut) return true;
    if (selectedStyle == null) return false;
    if (selectedStyle == customHairStyleId) return _notes.text.trim().isNotEmpty;
    return true;
  }

  void _onContinue(ServiceDetails details, String? styleId) {
    // TODO: navigate to booking with details.id, styleId, _notes.text.trim()
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Continue: ${styleId ?? 'no style'}')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final details = ref.watch(serviceDetailsProvider(widget.serviceId));
    final styleId = ref.watch(selectedHairStyleProvider(widget.serviceId));

    return Scaffold(
      appBar: AppBar(title: const Text('Service details')),
      body: AsyncStateView(
        value: details,
        onRetry: () => ref.invalidate(serviceDetailsProvider(widget.serviceId)),
        data: (data) => Column(
          children: [
            Expanded(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 800),
                  child: ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      _HeroImage(url: data.imageUrl),
                      const SizedBox(height: 16),
                      _Header(details: data),
                      const SizedBox(height: 20),
                      if (_type == ServiceType.haircut)
                        _HaircutSection(
                          styles: data.hairStyles,
                          selectedId: styleId,
                          notes: _notes,
                          onSelect: (id) => ref
                              .read(selectedHairStyleProvider(widget.serviceId)
                              .notifier)
                              .state = id,
                          onNotesChanged: () => setState(() {}),
                        )
                      else
                        _GenericSection(notes: _notes),
                    ],
                  ),
                ),
              ),
            ),
            _BottomBar(
              price: data.price,
              enabled: _canContinue(styleId),
              onPressed: () => _onContinue(data, styleId),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroImage extends StatelessWidget {
  const _HeroImage({required this.url});
  final String url;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: AspectRatio(
        aspectRatio: 16 / 10,
        child: _NetImage(url: url),
      ),
    );
  }
}

class _NetImage extends StatelessWidget {
  const _NetImage({required this.url});
  final String url;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Image.network(
      url,
      fit: BoxFit.cover,
      loadingBuilder: (c, child, p) => p == null
          ? child
          : ColoredBox(color: scheme.surfaceContainerHighest),
      errorBuilder: (c, e, s) => ColoredBox(
        color: scheme.surfaceContainerHighest,
        child: Icon(Icons.image_not_supported_outlined,
            color: scheme.onSurfaceVariant),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.details});
  final ServiceDetails details;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          details.name,
          style: theme.textTheme.headlineSmall
              ?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [
            Chip(
              avatar: const Icon(Icons.payments_outlined, size: 18),
              label: Text('৳${details.price}'),
            ),
            Chip(
              avatar: const Icon(Icons.schedule, size: 18),
              label: Text('${details.minutes} min'),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(details.description, style: theme.textTheme.bodyMedium),
      ],
    );
  }
}

class _HaircutSection extends StatelessWidget {
  const _HaircutSection({
    required this.styles,
    required this.selectedId,
    required this.notes,
    required this.onSelect,
    required this.onNotesChanged,
  });
  final List<HairStyle> styles;
  final String? selectedId;
  final TextEditingController notes;
  final ValueChanged<String> onSelect;
  final VoidCallback onNotesChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isCustom = selectedId == customHairStyleId;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Choose a hairstyle',
          style: theme.textTheme.titleMedium
              ?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 12),
        LayoutBuilder(
          builder: (context, constraints) {
            final w = constraints.maxWidth;
            final columns = w >= 600 ? 4 : 2;
            final itemWidth = (w - 12 * (columns - 1)) / columns;
            return Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                for (final s in styles)
                  SizedBox(
                    width: itemWidth,
                    child: _StyleCard(
                      label: s.name,
                      selected: selectedId == s.id,
                      onTap: () => onSelect(s.id),
                      child: _NetImage(url: s.imageUrl),
                    ),
                  ),
                SizedBox(
                  width: itemWidth,
                  child: _StyleCard(
                    label: 'Custom',
                    selected: isCustom,
                    onTap: () => onSelect(customHairStyleId),
                    child: ColoredBox(
                      color: theme.colorScheme.secondaryContainer,
                      child: Icon(
                        Icons.edit_outlined,
                        size: 36,
                        color: theme.colorScheme.onSecondaryContainer,
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
        if (isCustom) ...[
          const SizedBox(height: 16),
          TextField(
            controller: notes,
            onChanged: (_) => onNotesChanged(),
            minLines: 3,
            maxLines: 5,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(
              labelText: 'Describe your style',
              hintText: 'e.g. low fade, 2 cm on top, keep the sides short',
              alignLabelWithHint: true,
              border: OutlineInputBorder(),
            ),
          ),
        ],
      ],
    );
  }
}

class _StyleCard extends StatelessWidget {
  const _StyleCard({
    required this.label,
    required this.selected,
    required this.onTap,
    required this.child,
  });
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? scheme.primary : scheme.outlineVariant,
            width: selected ? 2 : 1,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: Column(
            children: [
              AspectRatio(
                aspectRatio: 1,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    child,
                    if (selected)
                      Positioned(
                        top: 8,
                        right: 8,
                        child: CircleAvatar(
                          radius: 12,
                          backgroundColor: scheme.primary,
                          child: Icon(Icons.check,
                              size: 16, color: scheme.onPrimary),
                        ),
                      ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GenericSection extends StatelessWidget {
  const _GenericSection({required this.notes});
  final TextEditingController notes;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: notes,
      minLines: 2,
      maxLines: 4,
      decoration: const InputDecoration(
        labelText: 'Notes (optional)',
        alignLabelWithHint: true,
        border: OutlineInputBorder(),
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar({
    required this.price,
    required this.enabled,
    required this.onPressed,
  });
  final num price;
  final bool enabled;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: scheme.surface,
      elevation: 3,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Total',
                      style: TextStyle(color: scheme.onSurfaceVariant)),
                  Text(
                    '৳$price',
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.w800),
                  ),
                ],
              ),
              const SizedBox(width: 24),
              Expanded(
                child: FilledButton(
                  onPressed: enabled ? onPressed : null,
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(52),
                  ),
                  child: const Text('Continue'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}