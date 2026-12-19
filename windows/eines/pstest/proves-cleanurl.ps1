$casos = @(
  @('https://www.youtube.com/watch?v=dQw4w9WgXcQ&list=PLx0sYbCqOb8TBPRdmBHs5Iftvv9TPboYG&index=3', 'https://www.youtube.com/watch?v=dQw4w9WgXcQ'),
  @('https://www.youtube.com/watch?v=dQw4w9WgXcQ&t=42s', 'https://www.youtube.com/watch?v=dQw4w9WgXcQ'),
  @('https://www.youtube.com/watch?list=PLabc&v=dQw4w9WgXcQ&pp=ygUE', 'https://www.youtube.com/watch?v=dQw4w9WgXcQ'),
  @('https://youtu.be/dQw4w9WgXcQ?si=AbCdEf123&t=10', 'https://www.youtube.com/watch?v=dQw4w9WgXcQ'),
  @('https://m.youtube.com/watch?v=dQw4w9WgXcQ&feature=share', 'https://www.youtube.com/watch?v=dQw4w9WgXcQ'),
  @('https://music.youtube.com/watch?v=dQw4w9WgXcQ&list=RDAMVM', 'https://www.youtube.com/watch?v=dQw4w9WgXcQ'),
  @('https://www.youtube.com/shorts/aBc-_12XyZ9?feature=share', 'https://www.youtube.com/watch?v=aBc-_12XyZ9'),
  @('https://www.youtube.com/live/aBc-_12XyZ9?si=xyz', 'https://www.youtube.com/watch?v=aBc-_12XyZ9'),
  @('https://www.youtube-nocookie.com/embed/dQw4w9WgXcQ?start=5', 'https://www.youtube.com/watch?v=dQw4w9WgXcQ'),
  @('HTTPS://WWW.YOUTUBE.COM/watch?v=dQw4w9WgXcQ&list=x', 'https://www.youtube.com/watch?v=dQw4w9WgXcQ'),
  @('https://www.youtube.com/playlist?list=PLx0sYbCqOb8TBPRdmBHs5Iftvv9TPboYG', 'https://www.youtube.com/playlist?list=PLx0sYbCqOb8TBPRdmBHs5Iftvv9TPboYG'),
  @('https://www.youtube.com/@canal/videos', 'https://www.youtube.com/@canal/videos'),
  @('https://vimeo.com/123456?share=copy&x=1', 'https://vimeo.com/123456?share=copy&x=1'),
  @('https://notyoutube.com/watch?v=dQw4w9WgXcQ&list=x', 'https://notyoutube.com/watch?v=dQw4w9WgXcQ&list=x'),
  @('https://www.youtube.com.evil.com/watch?v=dQw4w9WgXcQ&a=b', 'https://www.youtube.com.evil.com/watch?v=dQw4w9WgXcQ&a=b')
)
$ok = 0
foreach ($c in $casos) {
  $r = Get-CleanUrl $c[0]
  if ($r -ceq $c[1]) { $ok++ } else { "FALLA: $($c[0])`n   dona:   $r`n   esperat: $($c[1])" }
}
"$ok de $($casos.Count) proves correctes"
