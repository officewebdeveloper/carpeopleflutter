import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:keyboard_dismisser/keyboard_dismisser.dart';

import '../../../../core/widgets/adaptive_scaffold.dart';
import '../../../../core/widgets/android_app_bar.dart';
import '../../../../core/widgets/back_button.dart';
import '../../../../core/widgets/custom_footer.dart';
import '../../../../core/widgets/custom_loading_widget.dart';
import '../../../../core/widgets/http_error_widget.dart';
import '../../../../core/widgets/ios_navigation_bar.dart';
import '../../../../core/widgets/widget_view.dart';
import '../../domain/util/driver_license_util.dart';
import '../bloc/edit_user_info_bloc.dart';
import '../bloc/get_user_info_bloc.dart';
import '../bloc/update_user_image_bloc.dart';
import '../widgets/edit_profile_driver_license.dart';
import '../widgets/edit_profile_phone_number_card.dart';
import '../widgets/edit_profile_user_info_card.dart';
import '../widgets/edit_user_info_card.dart';
import 'edit_profile_page.dart';

class EditProfilePageView
    extends WidgetView<EditProfilePage, EditProfilePageController> {
  const EditProfilePageView(EditProfilePageController state, {Key? key})
      : super(state, key: key);

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      appBar: AndroidAppBar(
        title: state.locale!.editProfile,
        leading: CustomBackButton(context),
      ),
      cupertinoNavBar: IOSNavigationBar(
        title: state.locale!.editProfile,
        leading: CustomBackButton(context),
      ),
      body: KeyboardDismisser(
        child: SafeArea(
          child: BlocListener<EditUserInfoBloc, EditUserInfoState>(
            listener: state.editUserInfoStateHandler,
            child: BlocBuilder<GetUserInfoBloc, GetUserInfoState>(
              builder: (context, uiState) {
                if (uiState is GetUserInfoLoading) {
                  return const CustomLoadingWidget(pop: true);
                } else if (uiState is GetUserInfoLoaded) {
                  return Column(
                    children: [
                      Expanded(
                        child: ListView(
                          children: [
                            SizedBox(
                              width: double.infinity,
                              child: Column(
                                children: <Widget>[
                                  BlocConsumer<UpdateUserImageBloc,
                                      UpdateUserImageState>(
                                    listener: state.updatUserImageState,
                                    builder: (context, uiState) {
                                      return EditProfileUserInfoCard(
                                        editProfileImageState:
                                            state.editProfileImageState,
                                        updateProfileImage:
                                            state.updateProfileImage,
                                        onEditImageTap: state.onEditImageTap,
                                      );
                                    },
                                  ),
                                  EditProfilePhoneNumberCard(
                                    allowCalls: state.allowCalls,
                                    updateAllowCalls: state.updateAllowCalls,
                                  ),
                                  UserDriverLicenseCard(
                                    locale: state.locale,
                                    driverLicenseStatus: uiState
                                        .user.driverLicenseStatus
                                        ?.toInt(),
                                    handleDriverLicenseState: DriverLicenseUtil
                                        .handleDriverLicenseState,
                                    onDriversLicenseTapped: (str) =>
                                        DriverLicenseUtil
                                            .onDriversLicenseTapped(
                                                context, str),
                                  ),
                                  EditUserInfoCard(
                                    formKey: state.formKey,
                                    controller: state.controller,
                                    locale: state.locale,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      _SaveButton(
                        locale: state.locale,
                        onSaveTap: state.onSaveTap,
                      ),
                    ],
                  );
                } else if (uiState is GetUserInfoError) {
                  return HttpErrorWidget(
                    failure: uiState.failure,
                    onRetry: state.getUser,
                  );
                } else {
                  return const Offstage();
                }
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _SaveButton extends StatelessWidget {
  const _SaveButton({
    Key? key,
    required this.locale,
    required this.onSaveTap,
  }) : super(key: key);

  final AppLocalizations? locale;
  final VoidCallback onSaveTap;

  @override
  Widget build(BuildContext context) {
    return CustomFooter(onTap: onSaveTap, title: locale!.save);
  }
}
