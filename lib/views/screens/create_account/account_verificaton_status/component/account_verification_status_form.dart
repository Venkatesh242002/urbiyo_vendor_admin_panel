import 'package:material_ui/material_ui.dart';
import 'package:vlr/services/constants.dart';
import 'package:vlr/services/custom_text.dart';
import 'package:vlr/services/theme.dart';
import 'package:vlr/views/base/custom_button.dart';
import 'package:vlr/views/base/custom_image.dart';
import 'package:vlr/views/utility/app_them_helper.dart';

class AccountVerificationStatusForm extends StatelessWidget {
  final bool verificationCurrentStatusPending;
  final bool verificationCurrentStatusRejected;
  final bool verificationCurrentStatusSuccess;

  const AccountVerificationStatusForm(
      {super.key,
      required this.verificationCurrentStatusPending,
      required this.verificationCurrentStatusRejected,
      required this.verificationCurrentStatusSuccess});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Expanded(
              flex: 2,
              child: CustomImage(
                path: verificationCurrentStatusRejected
                    ? context.imagesVerificationRejecter
                    : context.imagesVerificationPending,
                fit: BoxFit.cover,
              ),
            ),
            Expanded(
              flex: 4,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomText(
                    verificationCurrentStatusRejected
                        ? "Verification Rejected"
                        : "Verification Pending",
                    style: Helper(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(fontSize: 28),
                  ),
                  sizedBoxHeight(height: 8),
                  CustomText(
                    verificationCurrentStatusRejected
                        ? "Your salon registration could not be verified at this time."
                        : "Your salon registration is under review. We'll notify you once the verification is complete.",
                    style: Helper(context).textTheme.bodyMedium,
                    overflow: TextOverflow.clip,
                  ),
                  sizedBoxHeight(height: 12),

                  // Expected Time
                  _submitTimeWidget(
                      context: context,
                      verificationCurrentStatusPending:
                          verificationCurrentStatusPending,
                      verificationCurrentStatusRejected:
                          verificationCurrentStatusRejected,
                      verificationCurrentStatusSuccess:
                          verificationCurrentStatusSuccess),

                  sizedBoxHeight(height: 20),

                  // Verification Progress Steps
                ],
              ),
            ),
          ],
        ),
        sizedBoxHeight(height: 24),
        _buildVerificationSteps(
            context,
            verificationCurrentStatusPending,
            verificationCurrentStatusRejected,
            verificationCurrentStatusSuccess),
        _whatHappensWidget(context),
        sizedBoxHeight(height: 24),
        _bottomTwoButton(
            () {},
            () {},
            context,
            verificationCurrentStatusPending,
            verificationCurrentStatusRejected,
            verificationCurrentStatusSuccess)
      ],
    );
  }

  Container _submitTimeWidget(
      {required BuildContext context,
      required bool verificationCurrentStatusPending,
      required bool verificationCurrentStatusRejected,
      required bool verificationCurrentStatusSuccess}) {
    return Container(
        padding: const EdgeInsets.all(16),
        decoration: context.containerDecorationForImage,
        child: verificationCurrentStatusRejected
            ? Row(
                children: [
                  _submitTimeInfoWidget(Icons.badge_outlined, "Application ID",
                      "URB-SAL-10248", context),
                  _submitTimeInfoWidget(Icons.event_outlined, "Submitted On ",
                      "16 Dec 2026, 10:24 AM", context),
                ],
              )
            : Row(
                children: [
                  Icon(
                    Icons.watch_later_outlined,
                    size: 40,
                    color: context.primaryColor,
                  ),
                  sizedBoxWidth(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          "Expected Time",
                          style: Helper(context).textTheme.bodySmall,
                        ),
                        CustomText(
                          "Up to 24 – 48 hours",
                          style: Helper(context).textTheme.bodyLarge?.copyWith(
                                color: context.textPrimary,
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                      ],
                    ),
                  ),
                ],
              ));
  }

  Widget _submitTimeInfoWidget(
    IconData iconData,
    String title,
    String subTitle,
    BuildContext context,
  ) {
    return Expanded(
      child: Row(
        children: [
          Icon(
            iconData,
            size: 20,
            color: context.greyTheme1,
          ),
          sizedBoxWidth(width: 8),
          Expanded(
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                title,
                style: Helper(context).textTheme.labelMedium,
              ),
              sizedBoxHeight(height: 2),
              CustomText(
                subTitle,
                style:
                    Helper(context).textTheme.bodyLarge?.copyWith(fontSize: 13),
              ),
            ],
          ))
        ],
      ),
    );
  }

  Row _bottomTwoButton(
    Function()? firstButtonFun,
    Function()? secondButtonFun,
    BuildContext context,
    bool verificationCurrentStatusPending,
    bool verificationCurrentStatusRejected,
    bool verificationCurrentStatusSuccess,
  ) {
    return Row(
      children: [
        Expanded(
          child: CustomButton(
            onTap: firstButtonFun,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  verificationCurrentStatusRejected
                      ? Icons.edit_outlined
                      : Icons.replay,
                  color: context.whiteTheme,
                  size: 20,
                ),
                sizedBoxWidth(width: 8),
                CustomText(
                  verificationCurrentStatusPending
                      ? "Update & Resubmit"
                      : "Check Status",
                  style: Helper(context)
                      .textTheme
                      .titleSmall
                      ?.copyWith(color: context.whiteTheme),
                ),
              ],
            ),
          ),
        ),
        sizedBoxWidth(width: 16),
        Expanded(
            child: CustomButton(
          onTap: secondButtonFun,
          type: ButtonType.secondary,
          borderColor: context.primaryColor,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.support_agent,
                color: context.primaryColor,
                size: 20,
              ),
              sizedBoxWidth(width: 8),
              CustomText(
                "Contact Support",
                style: Helper(context)
                    .textTheme
                    .titleSmall
                    ?.copyWith(color: context.textPrimary),
              ),
            ],
          ),
        ))
      ],
    );
  }

  Container _whatHappensWidget(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: context.containerDecorationForImage,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.info_outline,
            color: context.primaryColorDark,
            size: 22,
          ),
          sizedBoxWidth(width: 17),
          Expanded(
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                "What happens next?",
                style: Helper(context).textTheme.bodyLarge,
              ),
              sizedBoxHeight(height: 4),
              Padding(
                padding: EdgeInsets.only(left: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      "Our team will verify your documents and business details.",
                      style: Helper(context).textTheme.bodyMedium,
                      overflow: TextOverflow.clip,
                    ),
                    CustomText(
                      "You'll receive an update via email, SMS, and app notification.",
                      style: Helper(context).textTheme.bodyMedium,
                      overflow: TextOverflow.clip,
                    ),
                    CustomText(
                      "Once approved, you can start listing products and receiving orders.",
                      style: Helper(context).textTheme.bodyMedium,
                      overflow: TextOverflow.clip,
                    ),
                  ],
                ),
              )
            ],
          ))
        ],
      ),
    );
  }

  Widget _buildVerificationSteps(
    BuildContext context,
    bool verificationCurrentStatusPending,
    bool verificationCurrentStatusRejected,
    bool verificationCurrentStatusSuccess,
  ) {
    // Determine the current verification status.
    // Rejected takes priority if inconsistent flags are received.
    final bool isRejected = verificationCurrentStatusRejected;

    final bool isSuccess = !isRejected && verificationCurrentStatusSuccess;

    // Default to pending if no status is provided.
    final bool isPending = !isRejected &&
        !isSuccess &&
        (verificationCurrentStatusPending ||
            (!verificationCurrentStatusPending &&
                !verificationCurrentStatusRejected &&
                !verificationCurrentStatusSuccess));

    final List<String> steps = [
      'Account Created',
      'Details Submitted',
      'Under Verification',
      isRejected ? 'Verification Rejected' : 'Verification Complete',
    ];

    final int completedStepCount = isSuccess
        ? 4
        : isRejected
            ? 3
            : 2;

    final int? currentStep = isPending
        ? 2
        : isRejected
            ? 3
            : null;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 20,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final double stepWidth = constraints.maxWidth / steps.length;

          return SizedBox(
            height: 82,
            child: Stack(
              children: [
                // Connector lines
                Positioned(
                  left: stepWidth / 2,
                  right: stepWidth / 2,
                  top: 14,
                  child: Row(
                    children: List.generate(
                      steps.length - 1,
                      (index) {
                        Color lineColor;

                        if (isSuccess) {
                          lineColor = context.successColor;
                        } else if (isRejected) {
                          lineColor = index < 2
                              ? context.successColor
                              : context.errorColor;
                        } else {
                          lineColor = index < 2
                              ? context.successColor
                              : context.borderColor;
                        }

                        return Expanded(
                          child: Container(
                            height: 3,
                            color: lineColor,
                          ),
                        );
                      },
                    ),
                  ),
                ),

                // Step indicators and titles
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: List.generate(
                    steps.length,
                    (index) {
                      final bool isCompleted = index < completedStepCount;

                      final bool isCurrent = index == currentStep;

                      final bool isRejectedStep = isRejected && index == 3;

                      final Color stepColor = isCompleted
                          ? context.successColor
                          : isRejectedStep
                              ? context.errorColor
                              : isCurrent
                                  ? context.primaryColor
                                  : context.greyText;

                      final Color indicatorBackground = isCompleted
                          ? context.successColor
                          : isRejectedStep
                              ? context.errorColor
                              : isCurrent
                                  ? context.primaryColorLight
                                  : context.surfaceColor;

                      final IconData stepIcon = isCompleted
                          ? Icons.check
                          : isRejectedStep
                              ? Icons.close
                              : isCurrent
                                  ? Icons.access_time
                                  : Icons.circle_outlined;

                      return Expanded(
                        child: Column(
                          children: [
                            // Step indicator
                            Container(
                              height: 30,
                              width: 30,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: indicatorBackground,
                                border: Border.all(
                                  color: stepColor,
                                  width: isCurrent || isRejectedStep ? 2 : 1.5,
                                ),
                              ),
                              child: Icon(
                                stepIcon,
                                size: isCurrent ? 19 : 17,
                                color: isCompleted || isRejectedStep
                                    ? Colors.white
                                    : stepColor,
                              ),
                            ),

                            const SizedBox(height: 8),

                            // Step title
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                              ),
                              child: Text(
                                steps[index],
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                style: Helper(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                      fontSize: 12,
                                      fontWeight: isCompleted ||
                                              isCurrent ||
                                              isRejectedStep
                                          ? FontWeight.w700
                                          : FontWeight.w500,
                                      color: stepColor,
                                    ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
