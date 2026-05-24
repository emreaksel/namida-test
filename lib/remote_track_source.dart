
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:namida/class/track.dart';
import 'package:namida/controller/indexer_controller.dart';
import 'package:namida/core/enums.dart';

class RemoteTrackSource {
  // JSON dosyanızın bulunduğu URL'yi buraya ekleyin.
  static const _url = 'https://github.com/benolanben/atesiask/blob/main/kaynak/baska.json';

  static Future<void> fetchAndLoadTracks() async {
    try {
      final response = await http.get(Uri.parse(_url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final trackList = data['sesler'] as List;

        final newTracks = <Track>[];
        int idCounter = 0;
        for (final item in trackList) {
          final url = item['url'] as String;
          newTracks.add(
            Track(
              trackId: 'remote_${idCounter++}',
              path: url,
              source: TrackSource.local, // Oynatıcının URL'leri işlemesi için bu şekilde bırakıyoruz.
              filename: url.split('/').last,
              title: item['parca_adi'],
              artist: item['seslendiren'],
              trackNumber: item['sira_no'],
              dateAdded: DateTime.now().millisecondsSinceEpoch,
              dateModified: 0,
              durationSeconds: 0, // Süre bilinmiyor, medya okunurken elde edilebilir.
              fileSize: 0,
            ),
          );
        }

        // Indexer'daki mevcut şarkı listesini temizleyip yenisini ekliyoruz.
        Indexer.inst.allTracks.clear();
        Indexer.inst.allTracks.addAll(newTracks);
        Indexer.inst.sortAndRefreshAllLists();
      } else {
        print('RemoteTrackSource: Failed to load tracks. Status code: ${response.statusCode}');
      }
    } catch (e, st) {
      print('RemoteTrackSource: Error fetching tracks: $e\n$st');
    }
  }
}

