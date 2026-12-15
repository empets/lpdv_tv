import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:formz/formz.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:lpdv_tv/core/alerte/app_alert.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/core/model/api/api_state.dart';
import 'package:lpdv_tv/feature/live/domaine/entities/live_chat_message.dart';
import 'package:lpdv_tv/feature/live/presentation/bloc/live_chat_bloc.dart';
import 'package:lpdv_tv/feature/live/presentation/live_api_state.dart';

/// Chat du direct [liveId] : historique et envoi (utilisateur connecté).
class LiveChatPanel extends StatefulWidget {
  const LiveChatPanel({super.key, required this.liveId});

  final String liveId;

  @override
  State<LiveChatPanel> createState() => _LiveChatPanelState();
}

class _LiveChatPanelState extends State<LiveChatPanel> {
  late final LiveChatBloc _bloc = getIt<LiveChatBloc>()
    ..add(FetchLiveChatEvent(widget.liveId));
  final TextEditingController _controller = TextEditingController();

  @override
  void didUpdateWidget(covariant LiveChatPanel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.liveId != oldWidget.liveId) {
      _bloc.add(FetchLiveChatEvent(widget.liveId));
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _bloc.close();
    super.dispose();
  }

  void _send() {
    final body = _controller.text.trim();
    if (body.isEmpty) return;
    _bloc.add(SendLiveChatMessageEvent(liveId: widget.liveId, body: body));
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _bloc,
      child: BlocListener<LiveChatBloc, ApiState<List<LiveChatMessage>>>(
        listenWhen: (_, state) => asSuccess(state)?.status != null,
        listener: (context, state) {
          final success = asSuccess(state)!;
          if (success.status == FormzSubmissionStatus.failure) {
            AppAlert.showError(context, success.error ?? 'Message non envoyé.');
          } else if (success.status == FormzSubmissionStatus.success) {
            _controller.clear();
          }
        },
        child: BlocBuilder<LiveChatBloc, ApiState<List<LiveChatMessage>>>(
          builder: (context, state) {
            final success = asSuccess(state);
            return LiveChatView(
              controller: _controller,
              messages: success?.data,
              errorMessage: state is FailedState<List<LiveChatMessage>>
                  ? (state.message ?? 'Chat indisponible.')
                  : null,
              isSending: success?.status == FormzSubmissionStatus.inProgress,
              onSend: _send,
            );
          },
        ),
      ),
    );
  }
}

/// Vue du chat sans logique : messages et champ de saisie.
/// `messages` nul = chargement en cours.
class LiveChatView extends StatelessWidget {
  const LiveChatView({
    super.key,
    required this.controller,
    required this.messages,
    required this.isSending,
    required this.onSend,
    this.errorMessage,
  });

  final TextEditingController controller;
  final List<LiveChatMessage>? messages;
  final bool isSending;
  final VoidCallback onSend;
  final String? errorMessage;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    final count = messages?.length;
    return Container(
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(7.r),
                decoration: BoxDecoration(
                  color: MyColors.primaryOrange.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.chat_bubble_rounded,
                  size: 14.r,
                  color: MyColors.primaryOrange,
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: Text(
                  'Chat en direct',
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.roboto(
                    color: palette.text,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              if (count != null)
                Text(
                  '$count message${count > 1 ? 's' : ''}',
                  style: GoogleFonts.roboto(
                    color: palette.muted,
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
            ],
          ),
          SizedBox(height: 14.h),
          _buildBody(palette),
          SizedBox(height: 14.h),
          _buildInput(palette),
        ],
      ),
    );
  }

  Widget _buildBody(MyPalette palette) {
    if (errorMessage != null) {
      return Text(
        errorMessage!,
        style: GoogleFonts.roboto(color: palette.muted, fontSize: 12.sp),
      );
    }
    final list = messages;
    if (list == null) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 16.h),
        child: const Center(
          child: CircularProgressIndicator(color: MyColors.primaryOrange),
        ),
      );
    }
    if (list.isEmpty) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        child: Center(
          child: Text(
            'Soyez le premier à écrire un message.',
            style: GoogleFonts.roboto(color: palette.muted, fontSize: 13.sp),
          ),
        ),
      );
    }
    return Column(
      children: list.map((message) => _ChatBubble(message: message)).toList(),
    );
  }

  Widget _buildInput(MyPalette palette) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: controller,
            minLines: 1,
            maxLines: 3,
            textInputAction: TextInputAction.send,
            style: GoogleFonts.roboto(color: palette.text, fontSize: 14.sp),
            decoration: InputDecoration(
              hintText: 'Écrire un message…',
              hintStyle: GoogleFonts.roboto(
                color: palette.muted,
                fontSize: 14.sp,
              ),
              filled: true,
              fillColor: palette.canvas,
              isDense: true,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16.w,
                vertical: 12.h,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(24.r),
                borderSide: BorderSide.none,
              ),
            ),
            onSubmitted: (_) => onSend(),
          ),
        ),
        SizedBox(width: 8.w),
        Material(
          color: isSending
              ? palette.muted.withValues(alpha: 0.4)
              : MyColors.primaryOrange,
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: isSending ? null : onSend,
            child: Padding(
              padding: EdgeInsets.all(11.r),
              child: isSending
                  ? SizedBox(
                      width: 18.r,
                      height: 18.r,
                      child: const CircularProgressIndicator(
                        strokeWidth: 2,
                        color: MyColors.primaryBlack,
                      ),
                    )
                  : Icon(
                      Icons.send_rounded,
                      size: 18.r,
                      color: MyColors.primaryBlack,
                    ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Couleurs de pseudo stables : un même utilisateur garde toujours la sienne.
const _nameColors = [
  MyColors.primaryOrange,
  Color(0xFF4FC3F7),
  Color(0xFF81C784),
  Color(0xFFBA68C8),
  Color(0xFFFFD54F),
];

class _ChatBubble extends StatelessWidget {
  const _ChatBubble({required this.message});

  final LiveChatMessage message;

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    final nameColor =
        _nameColors[message.userId.hashCode.abs() % _nameColors.length];
    final initial = message.userName.isEmpty
        ? '?'
        : message.userName.characters.first.toUpperCase();
    return Padding(
      padding: EdgeInsets.only(bottom: 10.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 15.r,
            backgroundColor: nameColor.withValues(alpha: 0.2),
            child: Text(
              initial,
              style: GoogleFonts.roboto(
                color: nameColor,
                fontSize: 12.sp,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 9.h),
              decoration: BoxDecoration(
                color: palette.canvas,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(4.r),
                  topRight: Radius.circular(14.r),
                  bottomLeft: Radius.circular(14.r),
                  bottomRight: Radius.circular(14.r),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          message.userName,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.roboto(
                            color: nameColor,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      SizedBox(width: 6.w),
                      Text(
                        _formatTime(message.createdAt),
                        style: GoogleFonts.roboto(
                          color: palette.muted,
                          fontSize: 10.sp,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 3.h),
                  Text(
                    message.body,
                    style: GoogleFonts.roboto(
                      color: palette.text,
                      fontSize: 13.sp,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

String _formatTime(String createdAt) {
  final date = DateTime.tryParse(createdAt)?.toLocal();
  if (date == null) return '';
  String two(int value) => value.toString().padLeft(2, '0');
  return '${two(date.hour)}:${two(date.minute)}';
}
