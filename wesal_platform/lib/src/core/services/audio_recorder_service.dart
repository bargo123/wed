import 'dart:io';
import 'package:injectable/injectable.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:fpdart/fpdart.dart';
import 'package:uuid/uuid.dart';
import 'package:just_audio/just_audio.dart' as just_audio;

@injectable
class AudioRecorderService {
  final FlutterSoundRecorder _recorder = FlutterSoundRecorder();
  final Uuid _uuid = const Uuid();
  final just_audio.AudioPlayer _audioPlayer = just_audio.AudioPlayer();
  
  bool _isRecording = false;
  String? _currentRecordingPath;

  /// Check and request microphone permission
  TaskEither<Exception, bool> requestPermission() {
    return TaskEither.tryCatch(() async {
      final status = await Permission.microphone.request();
      return status.isGranted;
    }, (error, stackTrace) => Exception(error.toString()));
  }

  /// Start recording audio
  TaskEither<Exception, String> startRecording() {
    return TaskEither.tryCatch(() async {
      if (_isRecording) {
        // If already recording, return current path
        return _currentRecordingPath ?? '';
      }

      // Request permission first
      final permissionResult = await requestPermission().run();
      final hasPermission = permissionResult.fold(
        (error) => false,
        (granted) => granted,
      );

      if (!hasPermission) {
        throw Exception('Microphone permission denied');
      }

      // Initialize recorder if not already done
      await _recorder.openRecorder();

      // Get temporary directory
      final tempDir = await getTemporaryDirectory();
      final fileName = 'audio_${_uuid.v4()}.aac';
      final filePath = '${tempDir.path}/$fileName';

      // Start recording with FlutterSound
      await _recorder.startRecorder(
        toFile: filePath,
        codec: Codec.aacADTS,
        bitRate: 128000,
        sampleRate: 44100,
      );

      _isRecording = true;
      _currentRecordingPath = filePath;
      
      return filePath;
    }, (error, stackTrace) => Exception(error.toString()));
  }

  /// Stop recording and return the audio file
  TaskEither<Exception, File> stopRecording() {
    return TaskEither.tryCatch(() async {
      if (!_isRecording) {
        throw Exception('Not currently recording');
      }

      await _recorder.stopRecorder();
      _isRecording = false;

      if (_currentRecordingPath == null || _currentRecordingPath!.isEmpty) {
        throw Exception('Failed to stop recording');
      }

      final file = File(_currentRecordingPath!);
      if (!await file.exists()) {
        throw Exception('Audio file not found');
      }

      _currentRecordingPath = null;
      return file;
    }, (error, stackTrace) => Exception(error.toString()));
  }

  /// Cancel current recording
  TaskEither<Exception, void> cancelRecording() {
    return TaskEither.tryCatch(() async {
      if (_isRecording) {
        await _recorder.stopRecorder();
        _isRecording = false;
        _currentRecordingPath = null;
      }
    }, (error, stackTrace) => Exception(error.toString()));
  }

  /// Check if currently recording
  bool get isRecording => _isRecording;

  /// Get current recording duration
  TaskEither<Exception, Duration> getRecordingDuration() {
    return TaskEither.tryCatch(() async {
      if (!_isRecording) {
        return Duration.zero;
      }
      
      // Note: This is a simplified duration calculation
      // In a real app, you'd want to track duration properly
      return Duration.zero;
    }, (error, stackTrace) => Exception(error.toString()));
  }

  /// Play audio message
  TaskEither<Exception, void> playAudio(String audioUrl) {
    return TaskEither.tryCatch(() async {
      await _audioPlayer.setUrl(audioUrl);
      await _audioPlayer.play();
    }, (error, stackTrace) => Exception(error.toString()));
  }

  /// Stop playing audio
  TaskEither<Exception, void> stopPlaying() {
    return TaskEither.tryCatch(() async {
      await _audioPlayer.stop();
    }, (error, stackTrace) => Exception(error.toString()));
  }

  /// Pause playing audio
  TaskEither<Exception, void> pausePlaying() {
    return TaskEither.tryCatch(() async {
      await _audioPlayer.pause();
    }, (error, stackTrace) => Exception(error.toString()));
  }

  /// Check if audio is playing
  bool get isPlaying => _audioPlayer.playing;

  /// Get audio player stream for UI updates
  Stream<just_audio.PlayerState> get playerStateStream => _audioPlayer.playerStateStream;

  /// Dispose resources
  Future<void> dispose() async {
    if (_isRecording) {
      await _recorder.stopRecorder();
    }
    await _recorder.closeRecorder();
    await _audioPlayer.dispose();
  }
}
