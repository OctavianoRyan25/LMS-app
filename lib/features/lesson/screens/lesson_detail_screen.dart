// lib/features/lesson/screens/lesson_detail_screen.dart
// MATERIAL DETAIL — Video player + Tab (Video / PDF / Kuis) — sesuai spec

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:video_player/video_player.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../../../core/theme/app_theme.dart';
import '../../../data/models/lesson_model.dart';

class LessonDetailScreen extends StatefulWidget {
  final LessonModel lesson;
  const LessonDetailScreen({super.key, required this.lesson});

  @override
  State<LessonDetailScreen> createState() => _LessonDetailScreenState();
}

class _LessonDetailScreenState extends State<LessonDetailScreen>
    with TickerProviderStateMixin {
  late final TabController _tabController;
  VideoPlayerController?   _videoController;
  bool _videoInitialized = false;

  LessonFile? get _pdfFile =>
      widget.lesson.files.where((f) => f.isPdf).firstOrNull;
  LessonFile? get _videoFile =>
      widget.lesson.files.where((f) => f.isVideo).firstOrNull;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() => setState(() {}));

    // Init video player jika ada URL
    final videoUrl = widget.lesson.videoUrl ?? _videoFile?.url;
    if (videoUrl != null && videoUrl.isNotEmpty) {
      _videoController = VideoPlayerController.networkUrl(Uri.parse(videoUrl))
        ..initialize().then((_) {
          if (mounted) setState(() => _videoInitialized = true);
        });
    }
  }

  @override
  void dispose() {
    _videoController?.dispose();
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lesson = widget.lesson;

    return Scaffold(
      backgroundColor: kBackground,
      // ── Header 40px ──────────────────────────────────────────────────────────
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(48),
        child: AppBar(
          backgroundColor: kBackground,
          surfaceTintColor: Colors.transparent,
          toolbarHeight: 48,
          leading: IconButton(
            icon: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                border: Border.all(color: kNeutral),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.arrow_back_ios_new_rounded,
                  color: kTextPrimary, size: 14),
            ),
            onPressed: () => context.pop(),
          ),
          title: Text(
            lesson.title,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: kTextPrimary,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.favorite_border_rounded,
                  color: kTextPrimary, size: 22),
              onPressed: () {},
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          // ── Video Player 240px ──────────────────────────────────────────────
          _VideoSection(
            controller: _videoController,
            initialized: _videoInitialized,
          ),

          // ── Tab Navigation 48px ─────────────────────────────────────────────
          Container(
            height: 48,
            decoration: const BoxDecoration(
              color: kSurface,
              border: Border(bottom: BorderSide(color: kNeutral)),
            ),
            child: TabBar(
              controller: _tabController,
              labelColor: kPrimary,
              unselectedLabelColor: kTextAlt,
              indicatorColor: kPrimary,
              indicatorWeight: 2,
              labelStyle: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
              unselectedLabelStyle: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w400,
              ),
              tabs: const [
                Tab(text: 'Video'),
                Tab(text: 'Materi PDF'),
                Tab(text: 'Kuis'),
              ],
            ),
          ),

          // ── Tab Content ─────────────────────────────────────────────────────
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                // Tab 1: Video + Transcript
                _VideoTab(lesson: lesson, controller: _videoController),

                // Tab 2: PDF Viewer
                _PdfTab(pdfFile: _pdfFile),

                // Tab 3: Kuis placeholder
                const _QuizTab(),
              ],
            ),
          ),

          // ── Bottom Navigation: Prev / Progress / Next ──────────────────────
          _BottomNav(lesson: lesson),
        ],
      ),
    );
  }
}

// ── Video Player Section ──────────────────────────────────────────────────────
class _VideoSection extends StatefulWidget {
  final VideoPlayerController? controller;
  final bool initialized;
  const _VideoSection({this.controller, required this.initialized});

  @override
  State<_VideoSection> createState() => _VideoSectionState();
}

class _VideoSectionState extends State<_VideoSection> {
  bool _isPlaying = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 240,
      color: Colors.black,
      child: widget.initialized && widget.controller != null
          ? GestureDetector(
              onTap: () {
                setState(() {
                  if (widget.controller!.value.isPlaying) {
                    widget.controller!.pause();
                    _isPlaying = false;
                  } else {
                    widget.controller!.play();
                    _isPlaying = true;
                  }
                });
              },
              child: Stack(
                alignment: Alignment.center,
                children: [
                  AspectRatio(
                    aspectRatio: widget.controller!.value.aspectRatio,
                    child: VideoPlayer(widget.controller!),
                  ),
                  if (!_isPlaying)
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: Colors.black45,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: const Icon(Icons.play_arrow_rounded,
                          color: Colors.white, size: 32),
                    ),
                ],
              ),
            )
          : Stack(
              alignment: Alignment.center,
              children: [
                // Placeholder background
                Container(
                  color: const Color(0xFF1A1A2E),
                  child: const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.video_library_rounded,
                            color: Colors.white38, size: 48),
                        SizedBox(height: 8),
                        Text(
                          'Video tidak tersedia',
                          style: TextStyle(color: Colors.white38, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ),
                // Play button placeholder
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: kPrimary.withValues(alpha: 0.9),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.play_arrow_rounded,
                      color: Colors.white, size: 36),
                ),
              ],
            ),
    );
  }
}

// ── Tab 1: Video + Transcript ─────────────────────────────────────────────────
class _VideoTab extends StatelessWidget {
  final LessonModel lesson;
  final VideoPlayerController? controller;
  const _VideoTab({required this.lesson, this.controller});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(kMd),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (controller != null)
            VideoProgressIndicator(
              controller!,
              allowScrubbing: true,
              colors: const VideoProgressColors(
                playedColor: kPrimary,
                backgroundColor: kNeutral,
                bufferedColor: kLightPrimary,
              ),
              padding: EdgeInsets.zero,
            ),

          const SizedBox(height: kMd),

          const Text(
            'Deskripsi',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: kTextPrimary,
            ),
          ),
          const SizedBox(height: kSm),
          Text(
            lesson.description ??
                'Tidak ada deskripsi untuk materi ini.',
            style: const TextStyle(
              fontSize: 14,
              color: kTextAlt,
              height: 1.7,
            ),
          ),

          // Tags / files
          if (lesson.files.isNotEmpty) ...[
            const SizedBox(height: kMd),
            const Text(
              'File Terlampir',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: kTextPrimary,
              ),
            ),
            const SizedBox(height: kSm),
            ...lesson.files.map((f) => _FileItem(file: f)),
          ],
        ],
      ),
    );
  }
}

// ── Tab 2: PDF Viewer ──────────────────────────────────────────────────────────
class _PdfTab extends StatefulWidget {
  final LessonFile? pdfFile;
  const _PdfTab({this.pdfFile});

  @override
  State<_PdfTab> createState() => _PdfTabState();
}

class _PdfTabState extends State<_PdfTab> {
  late final WebViewController? _webController;

  @override
  void initState() {
    super.initState();
    if (widget.pdfFile != null) {
      _webController = WebViewController()
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..loadRequest(Uri.parse(
            'https://docs.google.com/viewer?url=${widget.pdfFile!.url}&embedded=true'));
    } else {
      _webController = null;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.pdfFile == null) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.picture_as_pdf_rounded, size: 48, color: kTextAlt),
            SizedBox(height: kMd),
            Text('Tidak ada file PDF', style: TextStyle(color: kTextAlt)),
          ],
        ),
      );
    }

    return Column(
      children: [
        Expanded(child: WebViewWidget(controller: _webController!)),

        // ── Download button ──────────────────────────────────────────────────
        Container(
          padding: const EdgeInsets.all(kMd),
          color: kSurface,
          child: Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kPrimary,
                    foregroundColor: Colors.white,
                    minimumSize: const Size.fromHeight(48),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                  onPressed: () {
                    // TODO: download PDF
                  },
                  icon: const Icon(Icons.download_rounded, size: 18),
                  label: const Text('Unduh PDF'),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ── Tab 3: Kuis ───────────────────────────────────────────────────────────────
class _QuizTab extends StatelessWidget {
  const _QuizTab();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.quiz_rounded, size: 48, color: kTextAlt),
          SizedBox(height: kMd),
          Text(
            'Belum ada kuis di materi ini',
            style: TextStyle(color: kTextAlt, fontSize: 14),
          ),
        ],
      ),
    );
  }
}

// ── Bottom Navigation 64px ────────────────────────────────────────────────────
class _BottomNav extends StatelessWidget {
  final LessonModel lesson;
  const _BottomNav({required this.lesson});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: kMd),
      decoration: const BoxDecoration(
        color: kSurface,
        border: Border(top: BorderSide(color: kNeutral)),
      ),
      child: Row(
        children: [
          // ── Back button ────────────────────────────────────────────────────
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: kTextPrimary,
              side: const BorderSide(color: kNeutral),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
              minimumSize: const Size(40, 40),
              padding: const EdgeInsets.symmetric(horizontal: kSm),
            ),
            onPressed: () => context.pop(),
            icon: const Icon(Icons.arrow_back_rounded, size: 18),
            label: const Text('Kembali', style: TextStyle(fontSize: 13)),
          ),

          // ── Progress dots ──────────────────────────────────────────────────
          const Spacer(),
          _ProgressDots(current: lesson.order),
          const Spacer(),

          // ── Next button ────────────────────────────────────────────────────
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: kPrimary,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
              minimumSize: const Size(40, 40),
              padding: const EdgeInsets.symmetric(horizontal: kSm),
              elevation: 0,
            ),
            onPressed: () {
              // TODO: navigasi ke lesson berikutnya
            },
            icon: const Text('Berikutnya', style: TextStyle(fontSize: 13)),
            label: const Icon(Icons.arrow_forward_rounded, size: 18),
          ),
        ],
      ),
    );
  }
}

class _ProgressDots extends StatelessWidget {
  final int current;
  const _ProgressDots({required this.current});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(3, (i) {
        final active = i == ((current - 1) % 3);
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 2),
          width: active ? 20 : 6,
          height: 6,
          decoration: BoxDecoration(
            color: active ? kPrimary : kNeutral,
            borderRadius: BorderRadius.circular(3),
          ),
        );
      }),
    );
  }
}

// ── File attachment item ──────────────────────────────────────────────────────
class _FileItem extends StatelessWidget {
  final LessonFile file;
  const _FileItem({required this.file});

  @override
  Widget build(BuildContext context) {
    final icon = file.isPdf
        ? Icons.picture_as_pdf_rounded
        : file.isVideo
            ? Icons.video_file_rounded
            : Icons.insert_drive_file_rounded;

    return Container(
      margin: const EdgeInsets.only(bottom: kSm),
      padding: const EdgeInsets.symmetric(horizontal: kMd, vertical: 12),
      decoration: BoxDecoration(
        border: Border.all(color: kNeutral),
        borderRadius: BorderRadius.circular(8),
        color: kSurface,
      ),
      child: Row(
        children: [
          Icon(icon, color: kPrimary, size: 20),
          const SizedBox(width: kSm),
          Expanded(
            child: Text(
              file.name,
              style: const TextStyle(fontSize: 13, color: kTextPrimary),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const Icon(Icons.download_rounded, color: kTextAlt, size: 18),
        ],
      ),
    );
  }
}
