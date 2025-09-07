import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zcart/data/interface/i_wallet_repository.dart';
import 'package:zcart/data/network/network_exception.dart';
import 'package:zcart/riverpod/state/wallet_state.dart';
import 'package:zcart/translations/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../data/models/wallet/wallet_transactions_model.dart';

class WalletNotifier extends StateNotifier<WalletState> {
  final IWalletRepository _iWalletRepository;

  WalletNotifier(this._iWalletRepository) : super(const WalletInitialState());

  Future getWalletTransaction() async {
    try {
      //final walletTransactionsModel = await _iWalletRepository.fetchWalletTransactions();
      //final count = _iWalletRepository.walletTransactionsCount();
      final walletTransactions = [
        TransactionData(
            id: 1,
            description: 'Payment',
            type: "wallet_invoice",
            date: '12/12/2012',
            amount: '500',
            amountRaw: 500,
            balance: '300',
            balanceRaw: '300'),
        TransactionData(
            id: 1,
            description: 'Payment',
            type: "wallet_invoice",
            date: '12/12/2012',
            amount: '500',
            amountRaw: 500,
            balance: '300',
            balanceRaw: '300'),
        TransactionData(
            id: 1,
            description: 'Payment',
            type: "wallet_invoice",
            date: '12/12/2012',
            amount: '500',
            amountRaw: 500,
            balance: '300',
            balanceRaw: '300'),
        TransactionData(
            id: 1,
            description: 'Payment',
            type: "wallet_invoice",
            date: '12/12/2012',
            amount: '500',
            amountRaw: 500,
            balance: '300',
            balanceRaw: '300'),
        TransactionData(
            id: 1,
            description: 'Payment',
            type: "wallet_invoice",
            date: '12/12/2012',
            amount: '500',
            amountRaw: 500,
            balance: '300',
            balanceRaw: '300')
      ];
      final count = 5;
      state = WalletLoadedState(walletTransactions, count);
    } on NetworkException {
      state = WalletErrorState(LocaleKeys.something_went_wrong.tr());
    }
  }

  Future getMoreTransactions() async {
    try {
      //final walletTransactions = await _iWalletRepository.fetchMoreWalletTransactions();
      //final count = _iWalletRepository.walletTransactionsCount();
      final walletTransactions = [
        TransactionData(
            id: 1,
            description: 'Payment',
            type: "wallet_invoice",
            date: '12/12/2012',
            amount: '500',
            amountRaw: 500,
            balance: '300',
            balanceRaw: '300'),
        TransactionData(
            id: 1,
            description: 'Payment',
            type: "wallet_invoice",
            date: '12/12/2012',
            amount: '500',
            amountRaw: 500,
            balance: '300',
            balanceRaw: '300'),
        TransactionData(
            id: 1,
            description: 'Payment',
            type: "wallet_invoice",
            date: '12/12/2012',
            amount: '500',
            amountRaw: 500,
            balance: '300',
            balanceRaw: '300'),
        TransactionData(
            id: 1,
            description: 'Payment',
            type: "wallet_invoice",
            date: '12/12/2012',
            amount: '500',
            amountRaw: 500,
            balance: '300',
            balanceRaw: '300'),
        TransactionData(
            id: 1,
            description: 'Payment',
            type: "wallet_invoice",
            date: '12/12/2012',
            amount: '500',
            amountRaw: 500,
            balance: '300',
            balanceRaw: '300')
      ];
      final count = 5;
      state = WalletLoadedState(walletTransactions, count);
    } on NetworkException {
      state = WalletErrorState(LocaleKeys.something_went_wrong.tr());
    }
  }
}
