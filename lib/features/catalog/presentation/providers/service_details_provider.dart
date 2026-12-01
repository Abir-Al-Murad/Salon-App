import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/hair_style.dart';

// TODO: replace the body with your repository call.
final serviceDetailsProvider =
FutureProvider.autoDispose.family<ServiceDetails, String>((ref, id) async {
  await Future<void>.delayed(const Duration(milliseconds: 300));
  return ServiceDetails(
    id: id,
    name: 'Haircut',
    description: 'Professional cut, wash and styling.',
    imageUrl: 'https://picsum.photos/seed/haircut/800/500',
    price: 300,
    minutes: 30,
    hairStyles: const [
      HairStyle(id: 'fade', name: 'Fade', imageUrl: 'https://picsum.photos/seed/fade/400/400'),
      HairStyle(id: 'undercut', name: 'Undercut', imageUrl: 'https://picsum.photos/seed/undercut/400/400'),
      HairStyle(id: 'crew', name: 'Crew cut', imageUrl: 'https://picsum.photos/seed/crew/400/400'),
      HairStyle(id: 'pompadour', name: 'Pompadour', imageUrl: 'https://picsum.photos/seed/pompadour/400/400'),
    ],
  );
});

final selectedHairStyleProvider =
StateProvider.autoDispose.family<String?, String>((ref, serviceId) => null);