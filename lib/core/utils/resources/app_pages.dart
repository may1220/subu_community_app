import 'package:easy_localization/easy_localization.dart';
import 'package:vshop/lang/locale_keys.g.dart';

enum APP_PAGE {
  splash,
  login,
  changePin,
  home,
  shops,
  notifications,
  notificationDetail,
  more,
  profile,
  forgotPin,
  checkPhoneForForgotPin,
  members,
  shopDetail,
  orders,
  invoiceDetail,
  orderDetail,
  completeOrderDetail,
  memberProfile,
  qrScanner,
  typeManual,
  memberChangePin,
  memberChangePhone,
  depositContract,
  fundReceiveContract,
  depositContractDetail,
  fundReceiveContractDetail,
  loanContract,
  activeLoanContractDetail,
  closedLoanContractDetail,
  createLoanContract,
  preCreatedLoanContracted,
  transferCreditPoint,
  collectCashDetail,
  paidDetail,
  fullScreenDialog,
  transactionList,
  staticPage
}

extension AppPageExtension on APP_PAGE {
  String get toPath {
    switch (this) {
      case APP_PAGE.splash:
        return "/";
      case APP_PAGE.home:
        return "/home";
      case APP_PAGE.login:
        return "/login";
      case APP_PAGE.shops:
        return "/shops";
      case APP_PAGE.notifications:
        return "/notifications";
      case APP_PAGE.notificationDetail:
        return "${APP_PAGE.notifications.toPath}/notification-detail";
      case APP_PAGE.more:
        return "/more";
      case APP_PAGE.profile:
        return "/profile";
      case APP_PAGE.changePin:
        return "/change-pin";
      case APP_PAGE.forgotPin:
        return "/forgot-pin";
      case APP_PAGE.checkPhoneForForgotPin:
        return "/check-phone-number";
      case APP_PAGE.fullScreenDialog:
        return "/fullscreen-dialog";
      case APP_PAGE.members:
        return "${APP_PAGE.home.toPath}/members";
      case APP_PAGE.memberProfile:
        return "${APP_PAGE.members.toPath}/profile";
      case APP_PAGE.memberChangePin:
        return "${APP_PAGE.memberProfile.toPath}/member-change-pin";
      case APP_PAGE.memberChangePhone:
        return "${APP_PAGE.memberProfile.toPath}/member-change-phone";
      case APP_PAGE.shopDetail:
        return "${APP_PAGE.shops.toPath}/details";
      case APP_PAGE.qrScanner:
        return '/qr-scanner';
      case APP_PAGE.typeManual:
        return '/type-Manual';
      case APP_PAGE.depositContract:
        return "${APP_PAGE.home.toPath}/deposit-contract";
      case APP_PAGE.fundReceiveContract:
        return "${APP_PAGE.home.toPath}/fundReceived-contract";
      case APP_PAGE.depositContractDetail:
        return "${APP_PAGE.depositContract.toPath}/:deposit_id";
      case APP_PAGE.fundReceiveContractDetail:
        return "${APP_PAGE.fundReceiveContract.toPath}/:fundReceived_id";
      case APP_PAGE.loanContract:
        return "${APP_PAGE.home.toPath}/loan-contract";
      case APP_PAGE.activeLoanContractDetail:
        return "${APP_PAGE.loanContract.toPath}/:loan_id/active";
      case APP_PAGE.closedLoanContractDetail:
        return "${APP_PAGE.loanContract.toPath}/:loan_id/closed";
      case APP_PAGE.createLoanContract:
        return "${APP_PAGE.loanContract.toPath}/create-loan-Contract";
      case APP_PAGE.preCreatedLoanContracted:
        return "${APP_PAGE.createLoanContract.toPath}/pre-create-loan-contract-data";
      case APP_PAGE.transferCreditPoint:
        return "${APP_PAGE.activeLoanContractDetail.toPath}/transfer";
      case APP_PAGE.collectCashDetail:
        return "${APP_PAGE.activeLoanContractDetail.toPath}/collect_cash";
      case APP_PAGE.paidDetail:
        return "${APP_PAGE.activeLoanContractDetail.toPath}/paid";
      case APP_PAGE.transactionList:
        return '${APP_PAGE.home.toPath}/transactions-lists';

      case APP_PAGE.orders:
        return "${APP_PAGE.home.toPath}/orders";
      case APP_PAGE.orderDetail:
        return "${APP_PAGE.orders.toPath}/order-detail";
      case APP_PAGE.invoiceDetail:
        return "${APP_PAGE.orderDetail.toPath}/invoice-detail";
      case APP_PAGE.staticPage:
        return '${APP_PAGE.more.toPath}/static';
      default:
        return "/home";
    }
  }

  String get toName {
    switch (this) {
      case APP_PAGE.home:
        return "HOME";
      case APP_PAGE.login:
        return "LOGIN";
      case APP_PAGE.splash:
        return "SPLASH";
      case APP_PAGE.shops:
        return "SHOPS";
      case APP_PAGE.notifications:
        return "NOTIFICATIONS";
      case APP_PAGE.notificationDetail:
        return "NOTIFICATIONDETAIL";
      case APP_PAGE.more:
        return "MORE";
      case APP_PAGE.profile:
        return "PROFILE";
      case APP_PAGE.changePin:
        return "CHANGE-PIN";
      case APP_PAGE.forgotPin:
        return "FORGOT-PIN";
      case APP_PAGE.checkPhoneForForgotPin:
        return "CHECKPHONENUMBER";
      case APP_PAGE.fullScreenDialog:
        return "FULLSCREENDIALOG";
      case APP_PAGE.members:
        return "MEMBERS";
      case APP_PAGE.memberProfile:
        return "MEMBERS-PROFILE";
      case APP_PAGE.memberChangePhone:
        return "MEMBERS-CHANGE-PHONE";
      case APP_PAGE.shopDetail:
        return "SHOPDETAIL";
      case APP_PAGE.qrScanner:
        return "QRSCANNER";
      case APP_PAGE.typeManual:
        return "TYPEMANUAL";
      case APP_PAGE.memberChangePin:
        return "MEMBERCHANGEPIN";
      case APP_PAGE.depositContract:
        return "DEPOSITCONTRACT";
      case APP_PAGE.depositContractDetail:
        return "DEPOSITCONTRACTDETAIL";
      case APP_PAGE.fundReceiveContract:
        return "FUNDRECEIVEDCONTRACT";
      case APP_PAGE.fundReceiveContractDetail:
        return "FUNDRECEIVEDCONTRACTDETAIL";
      case APP_PAGE.loanContract:
        return "LOANCONTRACT";
      case APP_PAGE.activeLoanContractDetail:
        return "ACTIVELOANCONTRACTDETAIL";
      case APP_PAGE.closedLoanContractDetail:
        return "CLOSEDLOANCONTRACTDETAIL";
      case APP_PAGE.createLoanContract:
        return "CREATELOANCONTRACT";
      case APP_PAGE.preCreatedLoanContracted:
        return "PRECREATELOANCONTRACT";
      case APP_PAGE.transferCreditPoint:
        return "TRANSFERCREDITPOINT";
      case APP_PAGE.collectCashDetail:
        return "COLLECTCASHDETAIL";
      case APP_PAGE.paidDetail:
        return "PAIDDETAIL";
      case APP_PAGE.transactionList:
        return 'TRANSACTIONLIST';
      case APP_PAGE.staticPage:
        return 'STATICPAGE';
      case APP_PAGE.orders:
        return "ORDER";
      case APP_PAGE.orderDetail:
        return "ORDERDETAIL";
      case APP_PAGE.invoiceDetail:
        return "INVOICEDETAIL";
      default:
        return "HOME";
    }
  }

  String get toTitle {
    switch (this) {
      case APP_PAGE.home:
        return "V Shop";
      case APP_PAGE.login:
        return "Log In";
      case APP_PAGE.splash:
        return "Splash";
      case APP_PAGE.shops:
        return LocaleKeys.home_shopstab.tr();
      case APP_PAGE.notifications:
        return LocaleKeys.home_notificationtab.tr();
      case APP_PAGE.notificationDetail:
        return "Notification Detail";
      case APP_PAGE.more:
        return LocaleKeys.home_moretab.tr();
      case APP_PAGE.profile:
        return LocaleKeys.home_moretab.tr();
      case APP_PAGE.changePin:
        return LocaleKeys.changepin_title.tr();
      case APP_PAGE.forgotPin:
        return LocaleKeys.forgotpin_title.tr();
      case APP_PAGE.checkPhoneForForgotPin:
        return LocaleKeys.forgotpin_title.tr();
      case APP_PAGE.members:
        return LocaleKeys.memberlist_title.tr();
      case APP_PAGE.memberProfile:
        return LocaleKeys.memberprofile_title.tr();
      case APP_PAGE.shopDetail:
        return LocaleKeys.shop_title.tr();
      case APP_PAGE.memberChangePin:
        return LocaleKeys.memberprofile_settingCard_changepin.tr();
      case APP_PAGE.memberChangePhone:
        return 'Change Member Phone Number';
      case APP_PAGE.depositContract:
        return LocaleKeys.depositcontract_title.tr();
      case APP_PAGE.depositContractDetail:
        return LocaleKeys.depositcontract_title.tr();
      case APP_PAGE.fundReceiveContract:
        return 'Fund Received Contract';
      case APP_PAGE.fundReceiveContractDetail:
        return 'Fund Received Contract';
      case APP_PAGE.loanContract:
        return LocaleKeys.loancontract_title.tr();
      case APP_PAGE.activeLoanContractDetail:
        return LocaleKeys.loancontractdetail_title.tr();
      case APP_PAGE.closedLoanContractDetail:
        return LocaleKeys.loancontractdetail_title.tr();
      case APP_PAGE.createLoanContract:
        return LocaleKeys.createloancontract_title.tr();
      case APP_PAGE.preCreatedLoanContracted:
        return LocaleKeys.confirmtocreateloancontract_title.tr();
      case APP_PAGE.transferCreditPoint:
        return LocaleKeys.transfer_title.tr();
      case APP_PAGE.fullScreenDialog:
        return "Transfer";
      case APP_PAGE.collectCashDetail:
        return LocaleKeys.collectcash_title.tr();
      case APP_PAGE.paidDetail:
        return LocaleKeys.paid_title.tr();
      case APP_PAGE.transactionList:
        return LocaleKeys.transactionhistory_title.tr();
      case APP_PAGE.staticPage:
        return 'Static Pages';

      case APP_PAGE.orders:
        return 'Orders';
      case APP_PAGE.orderDetail:
        return 'Order Detail';
      case APP_PAGE.invoiceDetail:
        return "Invoice Detail";
      default:
        return "V Shop";
    }
  }
}
