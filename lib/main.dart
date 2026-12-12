import 'dart:async';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

void main() {
  runApp(const FacedropStudioApp());
}

class FacedropStudioApp extends StatelessWidget {
  const FacedropStudioApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FACEDROP STUDIO AI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0A0A0A),
        useMaterial3: true,
      ),
      home: const StudioHome(),
    );
  }
}

class StudioHome extends StatefulWidget {
  const StudioHome({super.key});
  @override
  State<StudioHome> createState() => _StudioHomeState();
}

class _StudioHomeState extends State<StudioHome> {
  bool isRecording = false;
  bool voiceCloned = false;
  int recordSeconds = 0;
  Timer? timer;
  String status = "CGN GLOBAL - FIRST AI STUDIO IN AFRICA";
  String pickedMedia = "No image / video picked yet";
  final lyricsController = TextEditingController(text: "Niko Thiba but dreamin global...");
  String selectedBeat = "Trap - 140 BPM";
  double generateProgress = 0;
  bool isGenerating = false;
  String generatedResult = "";

  final beats = [
    "Trap - 140 BPM",
    "Classic - 90 BPM",
    "Bunching Bag - 85 BPM",
    "Afro Trap - 120 BPM",
    "Gospel Trap - 100 BPM",
  ];

  void toggleRecord() {
    if (isRecording) {
      timer?.cancel();
      setState(() {
        isRecording = false;
        voiceCloned = true;
        status = "VOICE CLONED ✅ - Ready to generate";
      });
    } else {
      setState(() {
        isRecording = true;
        recordSeconds = 0;
        voiceCloned = false;
        status = "RECORDING... Say: Yo it's Face";
      });
      timer = Timer.periodic(const Duration(seconds: 1), (_) {
        setState(() => recordSeconds++);
        if (recordSeconds >= 10) toggleRecord();
      });
    }
  }

  Future<void> pickMedia() async {
    final picker = ImagePicker();
    final XFile? file = await picker.pickImage(source: ImageSource.gallery);
    if (file != null) {
      setState(() => pickedMedia = "Picked: ${file.name}");
    }
  }

  Future<void> pickVideo() async {
    final picker = ImagePicker();
    final XFile? file = await picker.pickVideo(source: ImageSource.gallery);
    if (file != null) {
      setState(() => pickedMedia = "Video Picked: ${file.name}");
    }
  }

  Future<void> generateSong() async {
    if (!voiceCloned) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("First clone your voice - Hold mic to record")),
      );
      return;
    }
    setState(() {
      isGenerating = true;
      generateProgress = 0;
      generatedResult = "";
    });
    for (int i = 0; i <= 10; i++) {
      await Future.delayed(const Duration(milliseconds: 400));
      if (!mounted) return;
      setState(() => generateProgress = i / 10);
    }
    setState(() {
      isGenerating = false;
      generatedResult =
          "SONG READY 🔥\nBeat: $selectedBeat\nVoice: Your Cloned Voice\nLyrics: ${lyricsController.text}\nMedia: $pickedMedia\n\nTap SHARE to post to CGN!";
      status = "SONG GENERATED ✅";
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    lyricsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("FACEDROP STUDIO AI", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.black,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [Colors.purple.shade800, Colors.black]),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(children: [
              const Text("CGN RECORDS", style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
              const SizedBox(height: 4),
              Text(status, textAlign: TextAlign.center, style: const TextStyle(fontSize: 11, color: Colors.purpleAccent)),
            ]),
          ),
          const SizedBox(height: 20),

          // STEP 1 - VOICE
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.05), borderRadius: BorderRadius.circular(16)),
            child: Column(children: [
              const Text("STEP 1 - Clone Your Voice", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 6),
              const Text("Hold mic and say: Yo it's Face", style: TextStyle(color: Colors.white60)),
              const SizedBox(height: 16),
              GestureDetector(
                onTap: toggleRecord,
                child: Container(
                  width: 90, height: 90,
                  decoration: BoxDecoration(
                    color: isRecording ? Colors.red : Colors.redAccent.withOpacity(0.2),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.redAccent, width: 3),
                  ),
                  child: Icon(isRecording ? Icons.mic : Icons.mic_none, size: 40, color: Colors.white),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                isRecording ? "RECORDING... $recordSeconds s / 10s" : voiceCloned ? "VOICE CLONED ✅ Tap to re-record" : "TAP MIC TO RECORD",
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ]),
          ),
          const SizedBox(height: 16),

          // STEP 2 - MEDIA
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.05), borderRadius: BorderRadius.circular(16)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              const Text("STEP 2 - Pick Image / Video", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 10),
              Text(pickedMedia, style: const TextStyle(color: Colors.white70)),
              const SizedBox(height: 12),
              Row(children: [
                Expanded(child: ElevatedButton.icon(onPressed: pickMedia, icon: const Icon(Icons.image), label: const Text("IMAGE"))),
                const SizedBox(width: 10),
                Expanded(child: ElevatedButton.icon(onPressed: pickVideo, icon: const Icon(Icons.videocam), label: const Text("VIDEO"))),
              ]),
            ]),
          ),
          const SizedBox(height: 16),

          // STEP 3 - LYRICS + BEAT
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.05), borderRadius: BorderRadius.circular(16)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              const Text("STEP 3 - Lyrics + Beat", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 10),
              TextField(
                controller: lyricsController,
                maxLines: 4,
                decoration: InputDecoration(
                  hintText: "Write your lyrics...",
                  filled: true,
                  fillColor: Colors.white.withOpacity(0.05),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: selectedBeat,
                decoration: InputDecoration(border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
                items: beats.map((b) => DropdownMenuItem(value: b, child: Text(b))).toList(),
                onChanged: (v) => setState(() => selectedBeat = v!),
              ),
            ]),
          ),
          const SizedBox(height: 20),

          if (isGenerating) ...[
            LinearProgressIndicator(value: generateProgress, color: Colors.purpleAccent),
            const SizedBox(height: 8),
            Text("Generating... ${(generateProgress * 100).toInt()}%", textAlign: TextAlign.center),
            const SizedBox(height: 16),
          ],

          ElevatedButton.icon(
            onPressed: isGenerating ? null : generateSong,
            icon: const Icon(Icons.play_circle_fill),
            label: const Text("GENERATE SONG + VIDEO"),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.purpleAccent, minimumSize: const Size(double.infinity, 55)),
          ),
          const SizedBox(height: 16),

          if (generatedResult.isNotEmpty)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.green.withOpacity(0.1), borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.green)),
              child: Text(generatedResult, style: const TextStyle(fontWeight: FontWeight.bold)),
            ),

          const SizedBox(height: 20),
          const Center(child: Text("@facedropstudio • CGN GLOBAL", style: TextStyle(color: Colors.white24, fontSize: 11))),
        ],
      ),
    );
  }
}
