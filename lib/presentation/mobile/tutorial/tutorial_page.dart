import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purity/blocs/get_info_bloc/get_info_bloc.dart';
import 'package:purity/core/utilities/app_colors.dart';
import 'package:purity/core/utilities/app_themes.dart';
import 'package:purity/core/widgets/mobile/loading_widget.dart';
import 'package:purity/injections_init.dart' as injections;
import 'package:video_player/video_player.dart';

class TutorialPage extends StatefulWidget {
  const TutorialPage({super.key});

  @override
  State<TutorialPage> createState() => _TutorialPageState();
}

class _TutorialPageState extends State<TutorialPage> {
  VideoPlayerController? _videoPlayerController;
  ChewieController? _chewieController;
  bool _initialized = false;

  @override
  void initState() {
    super.initState();
    _initVideoPlayer();
  }

  Future<void> _initVideoPlayer() async {
    _videoPlayerController =
        VideoPlayerController.asset('assets/howToUseApp.mp4');

    try {
      await _videoPlayerController!.initialize();
      _chewieController = ChewieController(
        videoPlayerController: _videoPlayerController!,
        autoPlay: false,
        looping: false,
        aspectRatio: _videoPlayerController!.value.aspectRatio,
        materialProgressColors: ChewieProgressColors(
          playedColor: AppColors.primaryColor,
          handleColor: AppColors.primaryColor,
          backgroundColor: Colors.grey,
          bufferedColor: AppColors.primaryColor.withOpacity(0.5),
        ),
        placeholder: const Center(
          child: CircularProgressIndicator(color: AppColors.primaryColor),
        ),
        errorBuilder: (context, errorMessage) {
          return Center(
            child: Text(
              errorMessage,
              style: const TextStyle(color: Colors.white),
            ),
          );
        },
      );
      if (mounted) {
        setState(() {
          _initialized = true;
        });
      }
    } catch (e) {
      debugPrint("Error initializing video player: $e");
    }
  }

  @override
  void dispose() {
    _videoPlayerController?.dispose();
    _chewieController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          injections.inj<GetInfoBloc>()..add(GetInfoDataEvent()),
      child: Scaffold(
        // backgroundColor: AppColors.backgroungColor,
        resizeToAvoidBottomInset: false,
        body: CustomScrollView(
          slivers: [
            const SliverAppBar(
              title: Text('كيفية الاستخدام'),
            ),
            SliverFillRemaining(
              hasScrollBody: false,
              child: BlocBuilder<GetInfoBloc, GetInfoState>(
                builder: (context, state) {
                  if (state is LoadedInfoState) {
                    return Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 250,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: Colors.black,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.2),
                                  spreadRadius: 2,
                                  blurRadius: 5,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(15),
                              child: _initialized && _chewieController != null
                                  ? Chewie(controller: _chewieController!)
                                  : const Center(
                                      child: CircularProgressIndicator(
                                        color: AppColors.primaryColor,
                                      ),
                                    ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            state.infoResponse.videoTitle ?? '',
                            style: AppThemes.textStyle_18.copyWith(
                              fontWeight: FontWeight.bold,
                              color: AppColors.primaryColor,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            state.infoResponse.videoDescription ?? '',
                            style: AppThemes.textStyle_14.copyWith(
                              color: Colors.grey[700],
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    );
                  } else if (state is LoadingInfoState) {
                    return const LoadingWidget();
                  } else if (state is ErrorInfoState) {
                    return Center(child: Text(state.message));
                  }
                  return const SizedBox();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
