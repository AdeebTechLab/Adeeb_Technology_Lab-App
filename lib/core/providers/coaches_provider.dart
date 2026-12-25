import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

/// Coach model
class Coach {
  final String id;
  final String name;
  final String specialty;
  final String avatarUrl;
  final String category;

  const Coach({
    required this.id,
    required this.name,
    required this.specialty,
    required this.avatarUrl,
    required this.category,
  });

  factory Coach.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Coach(
      id: doc.id,
      name: data['name'] as String? ?? '',
      specialty: data['specialty'] as String? ?? '',
      avatarUrl: data['avatarUrl'] as String? ?? '',
      category: data['category'] as String? ?? '',
    );
  }
}

/// Coaches State
class CoachesState {
  final List<Coach> coaches;
  final bool isLoading;
  final String? error;

  const CoachesState({
    this.coaches = const [],
    this.isLoading = false,
    this.error,
  });

  CoachesState copyWith({
    List<Coach>? coaches,
    bool? isLoading,
    String? error,
  }) {
    return CoachesState(
      coaches: coaches ?? this.coaches,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

/// Coaches Notifier
class CoachesNotifier extends StateNotifier<CoachesState> {
  CoachesNotifier() : super(const CoachesState());

  Future<void> loadCoaches() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('coaches')
          .orderBy('name')
          .get();

      final coaches = snapshot.docs
          .map((doc) => Coach.fromFirestore(doc))
          .toList();

      if (mounted) {
        state = state.copyWith(isLoading: false, coaches: coaches);
      }
    } catch (e) {
      if (mounted) {
        state = state.copyWith(isLoading: false, error: e.toString());
      }
    }
  }

  Future<void> loadCoachesByCategory(String category) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('coaches')
          .where('category', isEqualTo: category)
          .orderBy('name')
          .get();

      final coaches = snapshot.docs
          .map((doc) => Coach.fromFirestore(doc))
          .toList();

      if (mounted) {
        state = state.copyWith(isLoading: false, coaches: coaches);
      }
    } catch (e) {
      if (mounted) {
        state = state.copyWith(isLoading: false, error: e.toString());
      }
    }
  }
}

/// Coaches State Provider
final coachesProvider =
    StateNotifierProvider<CoachesNotifier, CoachesState>((ref) {
  return CoachesNotifier();
});
