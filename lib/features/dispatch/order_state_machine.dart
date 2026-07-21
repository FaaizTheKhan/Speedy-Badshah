class OrderStateMachine {
  // Define strict allowed transitions
  static const Map<String, List<String>> allowedTransitions = {
    'broadcasted': ['accepted', 'cancelled'],
    'accepted': ['en_route_pickup', 'cancelled'],
    'en_route_pickup': ['arrived_pickup'],
    'arrived_pickup': ['picked_up'], // Requires OTP in verification module
    'picked_up': ['en_route_dropoff'],
    'en_route_dropoff': ['arrived_dropoff'],
    'arrived_dropoff': ['delivered'], // Requires OTP in verification module
    'delivered': [],
    'cancelled': [],
  };

  static bool canTransition(String currentState, String nextState) {
    if (!allowedTransitions.containsKey(currentState)) return false;
    return allowedTransitions[currentState]!.contains(nextState);
  }

  static String nextLogicalState(String currentState) {
    if (!allowedTransitions.containsKey(currentState) || allowedTransitions[currentState]!.isEmpty) {
      return currentState;
    }
    // Return the primary happy-path next state
    return allowedTransitions[currentState]!.first;
  }
}
