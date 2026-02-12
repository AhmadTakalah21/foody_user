import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

part 'payment_methods_state.dart';

@injectable
class PaymentMethodsCubit extends Cubit<PaymentMethodsState> {
  PaymentMethodsCubit() : super(PaymentMethodsInitial());
  final paymentMethods = [
    PaymentMethodModel(
      id: 1,
      image: "assets/paymentMethod/creditcard.png",
      title: "Credit card",
    ),
    PaymentMethodModel(
      id: 2,
      image: "assets/paymentMethod/paypal.png",
      title: "Paypal",
    ),
    PaymentMethodModel(
      id: 3,
      image: "assets/paymentMethod/google-pay.png",
      title: "Google pay",
    ),
    PaymentMethodModel(
      id: 4,
      image: "assets/paymentMethod/cash.png",
      title: "Cash on delivery",
    ),
    PaymentMethodModel(
      id: 5,
      image: "assets/paymentMethod/wallet.png",
      title: "Wallet",
    ),
  ];
}

class PaymentMethodModel {
  PaymentMethodModel({
    required this.id,
    required this.image,
    required this.title,
  });
  final int id;
  final String image;
  final String title;
}
