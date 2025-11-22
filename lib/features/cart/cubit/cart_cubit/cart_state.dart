abstract class CartState {}

class CartInitialState extends CartState {}

class CartProductAddState extends CartState {}

class CartProductRemoveState extends CartState {}

class CartQuantityChangedState extends CartState {}
