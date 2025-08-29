import 'package:dotted_border/dotted_border.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:vshop/core/extension/currency_format.dart';
import 'package:vshop/core/extension/string_extension.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/widget.dart';
import 'package:vshop/features/loan_contract/domain/entities/loan_contract_precreate_response.dart';
import 'package:vshop/features/loan_contract/presentation/cubit/check_active_loan_contract/precreated_loan_contract_cubit.dart';
import 'package:vshop/gen/assets.gen.dart';
import 'package:vshop/lang/locale_keys.g.dart';

enum LoanContractCreationStatus { success, fail }

class LoanContractPrecreateDialog extends StatelessWidget {
  final LoanContractPrecreateResponse preCreateData;
  const LoanContractPrecreateDialog({
    super.key,
    required this.preCreateData,
  });

  @override
  Widget build(BuildContext context) {
    LoanContractPrecreateData data = preCreateData.payload.data;
    return Scaffold(
      appBar: VShopAppBar(
          type: AppbarType.dialog,
          title: Text(
              data.status == LoanContractCreationStatus.success.name
                  ? LocaleKeys.general_confirm.tr()
                  : LocaleKeys.warning_title.tr(),
              style: Theme.of(context).appBarTheme.titleTextStyle)),
      body: VShopConstrainedBox(
        child: VShopCustomPadding(
          child: Column(
            children: [
              VerticalSpaceDivider(AppPadding.p16),
              data.status == LoanContractCreationStatus.success.name
                  ? Assets.images.confirm
                      .image(height: 150)
                      .animate(delay: 100.ms)
                      .fadeIn(duration: 600.ms, delay: 100.ms)
                      .scaleXY(
                          duration: 600.ms,
                          begin: 0.5,
                          curve: Curves.easeOutBack)
                  : Assets.images.warning.image(height: 150),
              VerticalSpaceDivider(AppPadding.p16),
              Expanded(
                child: data.status == LoanContractCreationStatus.success.name
                    ? confirmBodyWidget(context, data)
                    : Text(
                        data.message ??
                            "Before you create new contract, you would need to close active contract!!!",
                        style: context.titleLarge!.toNormal,
                        textAlign: TextAlign.center,
                      ),
              ),
              data.status == LoanContractCreationStatus.success.name
                  ? VShopThemeButton(
                      width: double.infinity,
                      onPressed: () {
                        context
                            .read<PrecreatedLoanContractCubit>()
                            .setup(data.members);
                        context.go(APP_PAGE.createLoanContract.toPath,
                            extra: data);
                      },
                      name: LocaleKeys.general_confirm.tr(),
                    )
                      .animate(delay: 4200.ms)
                      .fadeIn(duration: 600.ms, delay: 4200.ms)
                      .scaleXY(
                          duration: 600.ms,
                          begin: 0.5,
                          curve: Curves.easeOutBack)
                  : VShopThemeButton(
                      width: double.infinity,
                      onPressed: () {
                        context.pop();
                      },
                      name: LocaleKeys.general_ok.tr()),
            ],
          ),
        ),
      ),
    );
  }

  Column confirmBodyWidget(
      BuildContext context, LoanContractPrecreateData data) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          LocaleKeys.confirmtocreateloancontract_confirmationMessage.tr(),
          style: context.vshop20!.toSemiBold,
          textAlign: TextAlign.center,
        )
            .animate(delay: 300.ms)
            .fadeIn(duration: 2000.ms, delay: 300.ms)
            .move(begin: const Offset(-16, 0), curve: Curves.easeOutQuad),
        VerticalSpaceDivider(40),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              LocaleKeys.confirmtocreateloancontract_activemembers.tr(),
              style: context.bodyLarge!.toMedium,
              textAlign: TextAlign.center,
            )
                .animate(delay: 1200.ms)
                .fadeIn(duration: 2000.ms, delay: 1200.ms)
                .move(begin: const Offset(-16, 0), curve: Curves.easeOutQuad),
            Text(
              '${data.memberCount}'.toCurrentLocaleNumString(context),
              style: context.bodyLarge!.toLight,
              textAlign: TextAlign.center,
            )
                .animate(delay: 1200.ms)
                .fadeIn(duration: 2000.ms, delay: 1200.ms)
                .move(begin: const Offset(-16, 0), curve: Curves.easeOutQuad),
          ],
        ),
        VerticalSpaceDivider(AppPadding.p16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              LocaleKeys.confirmtocreateloancontract_yourpointbalance.tr(),
              style: context.bodyLarge!.toMedium,
              textAlign: TextAlign.center,
            )
                .animate(delay: 2200.ms)
                .fadeIn(duration: 2000.ms, delay: 2200.ms)
                .move(begin: const Offset(-16, 0), curve: Curves.easeOutQuad),
            Text(
              '${data.totalPoints?.toCurrencyFormat(context)}'
                  .toCredit(context),
              style: context.bodyLarge!.toLight,
              textAlign: TextAlign.center,
            )
                .animate(delay: 2200.ms)
                .fadeIn(duration: 2000.ms, delay: 2200.ms)
                .move(begin: const Offset(-16, 0), curve: Curves.easeOutQuad),
          ],
        ),
        VerticalSpaceDivider(AppPadding.p16),
        Expanded(
          child: Center(
            child: DottedBorder(
                    strokeWidth: 1,
                    strokeCap: StrokeCap.butt,
                    color: Theme.of(context).colorScheme.outline,
                    dashPattern: const [3, 3],
                    child: VShopCustomPadding(
                      verticle: 16,
                      child: Text(
                        LocaleKeys
                            .confirmtocreateloancontract_issuePointsMessage
                            .tr(namedArgs: {
                          "amount":
                              "${data.pointsEachMember?.toCurrencyFormat(context)} "
                        }),
                        style: context.bodyLarge!.toMedium,
                        textAlign: TextAlign.center,
                      ),
                    ))
                .animate(delay: 3200.ms)
                .fadeIn(duration: 2000.ms, delay: 3200.ms)
                .move(begin: const Offset(-16, 0), curve: Curves.easeOutQuad),
          ),
        ),
      ],
    );
  }
}
