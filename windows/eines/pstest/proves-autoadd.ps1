# Els mateixos casos que macos/Tests/casos-autoadd.swift
$casos = @(
  @('https://www.youtube.com/watch?v=dQw4w9WgXcQ', $true),
  @('https://www.youtube.com/playlist?list=PLx0sYbCqOb8TBPRdmBHs5Iftvv9TPboYG', $true),
  @('https://vimeo.com/123456', $true),
  @('https://www.dailymotion.com/video/x8abcde', $true),
  @('https://dai.ly/x8abcde', $true),
  @('https://vm.tiktok.com/ZMabc123/', $true),
  @('https://www.tiktok.com/@usuari/video/7312345678901234567', $true),
  @('https://www.instagram.com/reel/C1a2b3c4d5e/', $true),
  @('https://www.facebook.com/watch/?v=1234567890', $true),
  @('https://fb.watch/abcDEF123/', $true),
  @('https://x.com/usuari/status/1234567890123456789', $true),
  @('https://twitter.com/usuari/status/1234567890123456789', $true),
  @('https://www.twitch.tv/videos/1234567890', $true),
  @('https://soundcloud.com/artista/cancons-1', $true),
  @('https://artista.bandcamp.com/track/una-canco', $true),
  @('https://www.reddit.com/r/videos/comments/abc123/titol/', $true),
  @('https://www.bilibili.com/video/BV1xx411c7mD', $true),
  @('https://www.ted.com/talks/nom_de_la_xerrada', $true),
  @('https://archive.org/details/BigBuckBunny_124', $true),
  @('https://www.youtube.com/', $false),
  @('https://www.youtube.com/@canal/videos', $false),
  @('https://www.youtube.com/results?search_query=gats', $false),
  @('https://www.tiktok.com/explore', $false),
  @('https://www.instagram.com/usuari/', $false),
  @('https://www.facebook.com/usuari', $false),
  @('https://x.com/usuari', $false),
  @('https://soundcloud.com/search/sounds?q=jazz', $false),
  @('https://soundcloud.com/discover', $false),
  @('https://www.google.com/search?q=video', $false),
  @('https://notyoutube.com/watch?v=dQw4w9WgXcQ', $false),
  @('https://www.youtube.com.evil.com/watch?v=dQw4w9WgXcQ', $false),
  @('https://vimeo.com/channels/staffpicks', $false),
  @('https://example.com/video.mp4', $false)
)
$ok = 0
foreach ($c in $casos) {
  $r = Test-AutoAddUrl $c[0]
  if ($r -eq $c[1]) { $ok++ } else { "FALLA: $($c[0]) dona $r, esperat $($c[1])" }
}
"$ok de $($casos.Count) proves correctes"
