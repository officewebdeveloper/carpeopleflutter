// import 'package:bloc/bloc.dart';

// import '../../../data/models/price_model.dart';

// class FilterCarPriceCubit extends Cubit<PriceModel> {
//   FilterCarPriceCubit()
//       : super(PriceModel(
//           priceType: PriceType.all,
//           payFrom: 20,
//           payTo: 2000,
//           earnFrom: 20,
//           earnTo: 2000,
//         ));

//   void setEarnFrom(int earnFrom) {
//     emit(state.copyWith(earnFrom: earnFrom));
//   }

//   void setPriceType(PriceType priceType) {
//     emit(state.copyWith(priceType: priceType));
//   }

//   void setEarnTo(int earnTo) {
//     emit(state.copyWith(earnTo: earnTo));
//   }

//   void setPayFrom(int payFrom) {
//     emit(state.copyWith(payFrom: payFrom));
//   }

//   void setPayTo(int payTo) {
//     emit(state.copyWith(payTo: payTo));
//   }

//   void resetItems() {
//     emit(PriceModel(
//       priceType: PriceType.all,
//       payFrom: 20,
//       payTo: 2000,
//       earnFrom: 20,
//       earnTo: 2000,
//     ));
//   }
// }
