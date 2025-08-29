import 'package:auto_size_text/auto_size_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:full_screen_image/full_screen_image.dart';
import 'package:go_router/go_router.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:vshop/core/extension/currency_format.dart';
import 'package:vshop/core/extension/string_extension.dart';
import 'package:vshop/core/widget/error_snack_bar_widget.dart';
import 'package:vshop/features/loan_contract/presentation/widgets/collect_cash_detail_dialog.dart';
import 'package:vshop/core/utils/util.dart';
import 'package:vshop/core/widget/widget.dart';
import 'package:vshop/features/members/domain/entities/member_profile.dart';
import 'package:vshop/features/members/presentation/cubit/member_profile/member_profile_cubit.dart';
import 'package:vshop/lang/locale_keys.g.dart';

import '../../../../core/widget/vshop_banner_widget.dart';
import '../../../../gen/assets.gen.dart';
import '../../../auth/presentation/cubit/forgot_pin/forgot_pin_cubit.dart';
import '../../../loan_contract/domain/entities/loan_contract_detail.dart';
import '../cubit/profile_upload/profile_upload_cubit.dart';

class MemberProfileBodyWidget extends StatelessWidget {
  final String memberId;
  const MemberProfileBodyWidget({
    Key? key,
    required this.memberId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    context.read<MemberProfileCubit>().getMemberProfile(memberId);

    return BlocBuilder<MemberProfileCubit, MemberProfileState>(
      builder: (context, state) {
        var member = context.watch<MemberProfileCubit>().state;
        switch (member.status) {
          case MemberProfileStatus.initial:
            return const SizedBox();
          case MemberProfileStatus.loading:
            return const Center(child: CircularProgressIndicator());
          case MemberProfileStatus.success:
            return ProfileBodyWidget(
              memberProfile: member.memberProfile!,
            );

          case MemberProfileStatus.failure:
            return Center(child: FailureErrorWidget(failure: member.failure!));
        }
      },
    );
  }
}

class ProfileBodyWidget extends StatelessWidget {
  final MemberProfile memberProfile;
  const ProfileBodyWidget({
    required this.memberProfile,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    String profileImageUrl = memberProfile.profileImage;
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            color: context.colorScheme.secondary,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                VerticalSpaceDivider(12),
                BlocConsumer<ProfileUploadCubit, ProfileUploadState>(
                  listener: (context, state) {
                    state.maybeWhen(
                      orElse: () {},
                      error: (failure) {
                        showSnackBar(context,
                            message: '${failure.props.first}',
                            type: SnackBarType.success);
                      },
                      success: (uploadModel) {
                        showSnackBar(context,
                            message: 'Upload profile complete',
                            type: SnackBarType.success);
                      },
                    );
                  },
                  builder: (context, state) {
                    return Center(
                      child: Stack(
                        children: [
                          ProfileImageWidget(profileImageUrl: profileImageUrl),
                          Positioned(
                              bottom: 0,
                              right: 0,
                              child: SizedBox(
                                height: 25,
                                child: ElevatedButton(
                                    onPressed: () async {
                                      await showPickImageDialog(context,
                                          ((imageSource) async {
                                        try {
                                          ImagePicker _picker = ImagePicker();
                                          final XFile? pickedFile =
                                              await _picker.pickImage(
                                                  source: imageSource,
                                                  imageQuality: 50);

                                          if (pickedFile != null) {
                                            CroppedFile? croppedFile =
                                                await ImageCropper().cropImage(
                                              sourcePath: pickedFile.path,
                                              aspectRatio:
                                                  const CropAspectRatio(
                                                      ratioX: 1, ratioY: 1),
                                              compressFormat:
                                                  ImageCompressFormat.jpg,
                                              compressQuality: 50,
                                              uiSettings: [
                                                AndroidUiSettings(
                                                    toolbarTitle: 'Crop',
                                                    initAspectRatio:
                                                        CropAspectRatioPreset
                                                            .square,
                                                    lockAspectRatio: true),
                                                IOSUiSettings(
                                                  rotateButtonsHidden: true,
                                                  minimumAspectRatio: 1.0,
                                                ),
                                                WebUiSettings(
                                                  context: context,
                                                ),
                                              ],
                                            );
                                            if (croppedFile != null) {
                                              if (!context.mounted) {
                                                return;
                                              }
                                              context
                                                  .read<ProfileUploadCubit>()
                                                  .uploadImage(croppedFile,
                                                      memberProfile.id);
                                            }
                                          }
                                          debugPrint('${pickedFile?.path}');
                                        } catch (e) {
                                          debugPrint('$e');
                                        }
                                      }));
                                    },
                                    child: Text(memberProfile.profileImage == ''
                                        ? 'Upload'
                                        : 'Edit')),
                              ))
                        ],
                      ),
                    );
                  },
                ),
                VerticalSpaceDivider(12),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      (memberProfile.mmName.toString()),
                      style: context.titleLarge,
                    ),
                    HorizontalSpaceDivider(16),
                    if (memberProfile.isDisabled ?? false)
                      Text(
                        'Disable',
                        style: context.labelLarge,
                      )
                  ],
                ),
                VerticalSpaceDivider(12),
                VShopCustomPadding(
                  child: Text(
                    context.isEn
                        ? memberProfile.addressEnName
                        : memberProfile.addressMmName,
                    style: context.titleSmall,
                  ),
                ),
                VerticalSpaceDivider(8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      memberProfile.phoneNo
                          .toString()
                          .toCurrentLocaleNumString(context),
                      style: context.titleSmall,
                    ),
                    IconButton(
                        onPressed: () {
                          context.push(APP_PAGE.memberChangePhone.toPath,
                              extra: memberProfile.id);
                        },
                        icon: const Icon(Icons.edit))
                  ],
                ),
                VerticalSpaceDivider(12),
              ],
            ),
          ),
          Column(
            children: [
              memberProfile.status != 'active'
                  ? Container(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      color: context.colorScheme.error,
                      child: Column(
                        children: [
                          Center(
                            child: Text(
                              memberProfile.status == 'unverified'
                                  ? 'This Member is currently unverified'
                                  : 'This Member is currently deactivated!',
                              style: context.bodyMedium!
                                  .copyWith(color: context.colorScheme.onError),
                            ),
                          ),
                        ],
                      ),
                    )
                  : Container(),
              Stack(
                children: [
                  memberProfile.status == 'active'
                      ? Container(
                          height: 50,
                          color: context.colorScheme.secondary,
                        )
                      : const SizedBox(),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Card(
                      child: VShopCustomPadding(
                        verticle: 16,
                        child: Column(children: [
                          memberProfileLineString(
                              context, 'Member Type', memberProfile.memberType),
                          VerticalSpaceDivider(8),
                          memberProfileLineString(
                              context,
                              LocaleKeys.memberprofile_personalinfoCard_gender
                                  .tr(),
                              memberProfile.gender.toString()),
                          VerticalSpaceDivider(8),
                          memberProfileLineString(
                            context,
                            LocaleKeys
                                .memberprofile_personalinfoCard_dateofbirth
                                .tr(),
                            memberProfile.dateOfBirth.toDateFormat(context),
                          ),
                          VerticalSpaceDivider(8),
                          memberProfileLineString(
                            context,
                            LocaleKeys.memberprofile_personalinfoCard_nrcnumber
                                .tr(),
                            memberProfile.nrcNo.toString(),
                          ),
                          VerticalSpaceDivider(8),
                          memberProfileLineString(
                              context, 'Father Name', memberProfile.fatherName),
                          VerticalSpaceDivider(8),
                          memberProfileLineString(
                            context,
                            LocaleKeys.memberprofile_personalinfoCard_farmtype
                                .tr(),
                            memberProfile.farmTypeName.toString(),
                          ),
                          VerticalSpaceDivider(8),
                          memberProfileLineString(
                            context,
                            'Crop Type',
                            memberProfile.cropTypeName.toString(),
                          ),
                          VerticalSpaceDivider(8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                flex: 2,
                                child: Text(
                                  LocaleKeys
                                      .memberprofile_personalinfoCard_noofacre
                                      .tr(),
                                  style: context.bodyMedium!.toBold,
                                ),
                              ),
                              Expanded(
                                flex: 3,
                                child: Row(
                                  children: [
                                    Text(
                                      '${LocaleKeys.memberprofile_personalinfoCard_noofacre_own.tr()} - ',
                                      style: context.bodyMedium,
                                    ),
                                    Text(
                                      memberProfile.noOfOwnAcre
                                          .toString()
                                          .toCurrentLocaleNumString(context),
                                      style: context.bodyMedium,
                                    ),
                                    SizedBox(
                                      height: 20,
                                      child: VerticalDivider(
                                        thickness: 1,
                                        color: context.colorScheme.onSurface,
                                      ),
                                    ),
                                    Text(
                                      '${LocaleKeys.memberprofile_personalinfoCard_noofacre_rent.tr()} - ',
                                      style: context.bodyMedium,
                                    ),
                                    Text(
                                      memberProfile.noOfRentAcre
                                          .toString()
                                          .toCurrentLocaleNumString(context),
                                      style: context.bodyMedium,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          )
                        ]),
                      ),
                    ),
                  ),
                ],
              ),
              financialWidget(context),
              VShopCustomPadding(
                  child: Card(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding:
                            const EdgeInsets.only(top: 22, left: 16, bottom: 4),
                        child: Text(
                          LocaleKeys.memberprofile_settingCard_title.tr(),
                          style: context.titleMedium!.toBold,
                        ),
                      ),
                      BlocListener<ForgotPinCubit, ForgotPinState>(
                        listener: (context, state) {
                          state.maybeWhen(
                              loaded: (response) {
                                context.pop();

                                context.pushReplacement(
                                    APP_PAGE.forgotPin.toPath,
                                    extra: response.relatedCsPhone);
                              },
                              loading: () => showLoadingDialog(
                                  context, 'Wait', 'Processing'),
                              error: (failure) {
                                context.pop();
                                showSnackBar(context,
                                    message: failure.message ?? 'Error');
                              },
                              orElse: () {});
                        },
                        child: ListTile(
                          onTap: (() {
                            context
                                .read<ForgotPinCubit>()
                                .forgotPin(memberProfile.phoneNo);
                          }),
                          title: Text(
                            LocaleKeys.memberprofile_settingCard_forgotpin.tr(),
                            style: context.bodyMedium,
                          ),
                          trailing: const Icon(
                            Icons.arrow_forward_ios_rounded,
                            size: 16,
                          ),
                        ),
                      ),
                      ListTile(
                        onTap: (() {
                          context.push(APP_PAGE.memberChangePin.toPath,
                              extra: memberProfile.id);
                        }),
                        title: Text(
                          LocaleKeys.memberprofile_settingCard_changepin.tr(),
                          style: context.bodyMedium,
                        ),
                        trailing: const Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: 16,
                        ),
                      )
                    ]),
              )),
            ],
          )
        ],
      ),
    );
  }

  Row memberProfileLineString(BuildContext context, title, content) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          flex: 2,
          child: Text(
            title,
            style: context.bodyMedium!.toBold,
          ),
        ),
        Expanded(
          flex: 3,
          child: Text(
            content ?? '',
            textAlign: TextAlign.start,
            style: context.bodyMedium,
          ),
        ),
      ],
    );
  }

  VShopCustomPadding financialWidget(BuildContext context) {
    return VShopCustomPadding(
        child: Card(
      child: ClipRRect(
        child: VShopCustomBanner(
          isShow: !(memberProfile.borrowedCreditPoints == null),
          bannerTitle: '${memberProfile.loanStatus?.toUpperCase()}',
          bannerColor: memberProfile.loanStatus == 'paid'
              ? AppColors.successColor
              : AppColors.warningColor,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              VShopCustomPadding(
                  verticle: 16,
                  child: Text(
                    LocaleKeys.memberprofile_financialCard_title.tr(),
                    style: context.titleMedium!.toBold,
                  )),
              memberProfile.borrowedCreditPoints == null
                  ? VShopCustomPadding(
                      verticle: 16,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'ငွေချေးထားခြင်းမရှိပါ',
                            style: context.bodyMedium,
                          ),
                        ],
                      ),
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                          VShopCustomPadding(
                            verticle: 0,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      LocaleKeys
                                          .memberprofile_financialCard_loan
                                          .tr(),
                                    ),
                                    Text(
                                      memberProfile.borrowedCreditPoints
                                              ?.toCurrencyFormat(context) ??
                                          '',
                                      style: context.titleMedium?.toBold,
                                    )
                                  ],
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      LocaleKeys
                                          .memberprofile_financialCard_used
                                          .tr(),
                                    ),
                                    Text(
                                      memberProfile.usedCreditPoints
                                              ?.toCurrencyFormat(context) ??
                                          '',
                                      style: context.titleMedium!.toBold,
                                    )
                                  ],
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      LocaleKeys
                                          .memberprofile_financialCard_walletbalance
                                          .tr(),
                                    ),
                                    Text(
                                      memberProfile.walletBalance
                                              ?.toCurrencyFormat(context) ??
                                          '',
                                      style: context.titleMedium!.toBold,
                                    )
                                  ],
                                )
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 16),
                            child: Container(
                              decoration: BoxDecoration(
                                  color:
                                      context.theme.colorScheme.surfaceVariant,
                                  borderRadius: const BorderRadius.only(
                                      bottomLeft: Radius.circular(12),
                                      bottomRight: Radius.circular(12))),
                              child: VShopCustomPadding(
                                  child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Expanded(
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                LocaleKeys
                                                    .memberprofile_financialCard_contractid
                                                    .tr(),
                                                style:
                                                    context.labelSmall!.toBold,
                                              ),
                                              Text(
                                                '#${memberProfile.contractRefId}',
                                                style: context.labelSmall
                                                    ?.copyWith(fontSize: 10),
                                              )
                                            ],
                                          ),
                                        ),
                                        HorizontalSpaceDivider(8),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                LocaleKeys
                                                    .memberprofile_financialCard_date
                                                    .tr(),
                                                style:
                                                    context.labelSmall!.toBold,
                                              ),
                                              Text(
                                                  memberProfile.loanCreatedDate
                                                          ?.toDateFormat(
                                                              context) ??
                                                      '',
                                                  style: context.labelSmall)
                                            ],
                                          ),
                                        ),
                                        HorizontalSpaceDivider(8),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  Expanded(
                                                    child: AutoSizeText(
                                                      LocaleKeys
                                                          .memberprofile_financialCard_paybackdate
                                                          .tr(),
                                                      style: context
                                                          .labelSmall!.toBold,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              Text(
                                                  memberProfile.paybackDate
                                                          ?.toDateFormat(
                                                              context) ??
                                                      "",
                                                  style: context.labelSmall)
                                            ],
                                          ),
                                        ),
                                        HorizontalSpaceDivider(8),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                LocaleKeys
                                                    .memberprofile_financialCard_amount
                                                    .tr(),
                                                style:
                                                    context.labelSmall!.toBold,
                                              ),
                                              Text(
                                                  memberProfile.paybackCash
                                                          ?.toCurrencyFormat(
                                                              context) ??
                                                      '',
                                                  style: context.labelSmall)
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    width: 30,
                                    height: 30,
                                    child: IconButton(
                                        style: ButtonStyle(
                                            backgroundColor:
                                                MaterialStateProperty.all<
                                                    Color>(
                                          context.colorScheme.primary,
                                        )),
                                        color: context.colorScheme.onPrimary,
                                        iconSize: 16,
                                        onPressed: () {
                                          print(memberProfile.loanStatus);
                                          if (memberProfile.loanStatus ==
                                              'paid') {
                                            print('paid true');
                                            context.push(
                                                APP_PAGE.paidDetail.toPath,
                                                extra: ContractDetail(
                                                    borrowedCreditPoint:
                                                        memberProfile
                                                            .borrowedCreditPoints,
                                                    usedCreditPoint: memberProfile
                                                        .usedCreditPoints,
                                                    paybackCreditPoint:
                                                        memberProfile
                                                            .paybackCredit,
                                                    paybackCashAmount:
                                                        memberProfile
                                                            .paybackCash,
                                                    paybackDate: memberProfile
                                                        .paybackDate,
                                                    status: memberProfile
                                                        .loanStatus,
                                                    id: memberProfile
                                                        .contractId,
                                                    member: Member(
                                                      id: memberProfile.id,
                                                      memberId: memberProfile
                                                          .memberId!,
                                                      mmMemberName:
                                                          memberProfile.mmName,
                                                    )));
                                          } else if (memberProfile.loanStatus ==
                                              'to collect') {
                                            context.push(
                                                APP_PAGE
                                                    .collectCashDetail.toPath,
                                                extra: CollectCashDetailData(
                                                  loanId:
                                                      memberProfile.contractId!,
                                                  contractDetailId:
                                                      memberProfile
                                                          .contractDetailId!,
                                                  memberId:
                                                      memberProfile.memberId!,
                                                  mmMemberName:
                                                      memberProfile.mmName,
                                                  paybackDate: memberProfile
                                                      .paybackDate!,
                                                ));
                                          }
                                        },
                                        icon: const Icon(Icons
                                            .keyboard_arrow_right_rounded)),
                                  )
                                ],
                              )),
                            ),
                          )
                        ]),
            ],
          ),
        ),
      ),
    ));
  }

  Future<void> showPickImageDialog(
      BuildContext context, OnPickImageCallback onPick) async {
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          //title: Text("Title"),
          content: Column(mainAxisSize: MainAxisSize.min, children: [
            ListTile(
              onTap: () {
                onPick(ImageSource.camera);
                context.pop();
              },
              title: const Text('Take a photo'),
            ),
            ListTile(
              onTap: () {
                onPick(ImageSource.gallery);
                context.pop();
              },
              title: const Text('Pick Image from gallery'),
            )
          ]),
        );
      },
    );
  }
}

class ProfileImageWidget extends StatelessWidget {
  const ProfileImageWidget({
    Key? key,
    required this.profileImageUrl,
  }) : super(key: key);

  final String profileImageUrl;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileUploadCubit, ProfileUploadState>(
      builder: (context, state) {
        return state.maybeWhen(success: (uploadModel) {
          return ClipOval(
              child: SizedBox.fromSize(
            size: const Size.fromRadius(60),
            child: FullScreenWidget(
              disposeLevel: DisposeLevel.High,
              child: Center(
                child: Hero(
                  tag: "smallImage",
                  child: Image.network(uploadModel.payload!.data ?? '',
                      errorBuilder: (context, error, stackTrace) =>
                          Assets.images.person.image(),
                      scale: 1.0),
                ),
              ),
            ),
          ));
        }, orElse: () {
          return ClipOval(
            child: SizedBox.fromSize(
              size: const Size.fromRadius(60),
              child: FullScreenWidget(
                disposeLevel: DisposeLevel.High,
                child: Center(
                  child: Hero(
                    tag: "smallImage",
                    child: Image.network(profileImageUrl,
                        errorBuilder: (context, error, stackTrace) =>
                            Assets.images.person.image(),
                        scale: 1.0),
                  ),
                ),
              ),
            ),
          );
        });
      },
    );
  }
}

typedef OnPickImageCallback = void Function(ImageSource imageSource);
