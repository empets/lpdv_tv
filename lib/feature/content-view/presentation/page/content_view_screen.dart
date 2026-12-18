import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lpdv_tv/core/app_color/app_color.dart';
import 'package:lpdv_tv/core/injection/injection_container.dart';
import 'package:lpdv_tv/feature/content-view/domaine/usecase/record_content_view_usecase.dart';
import 'package:lpdv_tv/feature/content-view/presentation/bloc/content_view_bloc.dart';
import 'package:lpdv_tv/feature/content-view/presentation/bloc/content_view_event.dart';
import 'package:lpdv_tv/feature/content-view/presentation/bloc/content_view_state.dart';

/// Écran enregistrant la vue d'un contenu (`POST /analytics/view`).
///
/// Prend un [contentId] (UUID existant), enregistre la consultation dès
/// l'affichage et présente le contenu. L'authentification est optionnelle :
/// le header `Authorization: Bearer` est ajouté par l'intercepteur quand une
/// session est présente, et omis sinon.
class ContentViewScreen extends StatefulWidget {
  final String contentId;
  const ContentViewScreen({super.key, required this.contentId});

  @override
  State<ContentViewScreen> createState() => _ContentViewScreenState();
}

class _ContentViewScreenState extends State<ContentViewScreen> {
  late final ContentViewBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = ContentViewBloc(
      recordContentViewUsecase: getIt<RecordContentViewUsecase>(),
    );
    _bloc.add(RecordContentViewEvent(widget.contentId));
  }

  @override
  void dispose() {
    _bloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = MyPalette.of(context);
    return Scaffold(
      backgroundColor: palette.canvas,
      appBar: AppBar(
        title: const Text('Détail du contenu'),
        backgroundColor: palette.surface,
      ),
      body: BlocProvider(
        create: (_) => _bloc,
        child: BlocBuilder<ContentViewBloc, ContentViewState>(
          builder: (context, state) {
            if (state is ContentViewLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state is ContentViewError) {
              // L'affichage n'est pas bloqué en cas d'erreur d'enregistrement
              // de vue (spec content-view, scénario Échec d'enregistrement).
              return Center(
                child: Text(
                  'Contenu ${widget.contentId}',
                  style: GoogleFonts.roboto(
                    color: palette.text,
                    fontSize: 16.sp,
                  ),
                ),
              );
            }
            if (state is ContentViewRecorded) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.check_circle,
                      color: MyColors.primaryOrange,
                      size: 48.r,
                    ),
                    SizedBox(height: 12.h),
                    Text(
                      'Vue enregistrée',
                      style: GoogleFonts.roboto(
                        color: palette.text,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      'Contenu ${widget.contentId}',
                      style: GoogleFonts.roboto(
                        color: palette.muted,
                        fontSize: 14.sp,
                      ),
                    ),
                  ],
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
