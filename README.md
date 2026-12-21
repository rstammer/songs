# songs

My repertoire for making music with [robostage](https://github.com/rstammer/robostage).

robostage turns a song into a backing band: [Sonic Pi](https://sonic-pi.net)
plays drums, bass and keys, a lead sheet follows along chord by chord, and I
sing and play guitar on top. This repo is where those songs live, one folder
each, so they are versioned, play without the app and grow over time into the
set I take out on the street.

## The set

Three songs are my own, written for the band blackminded. The rest are covers
I like to play.

| Song | By | Key | BPM |
|---|---|---|---|
| [ocean](ocean/NOTES.md) | blackminded | Am | 130 |
| [fwd, fwd!](fwd_fwd/NOTES.md) | blackminded | Em | 140 |
| [Traveller](traveller/NOTES.md) | blackminded | C | 120 |
| [American Pie](american_pie/NOTES.md) | Don McLean | G | 138 |
| [Bliss](bliss/NOTES.md) | Muse | A | 146 |
| [Chop Suey!](chop_suey/NOTES.md) | System of a Down | Gm | 127 |
| [Crawling](crawling/NOTES.md) | Linkin Park | C#m | 105 |
| [Get Lucky](get_lucky/NOTES.md) | Daft Punk | F#m | 116 |
| [Haus am See](haus_am_see/NOTES.md) | Peter Fox | Gm | 82 |
| [Nothing Else Matters](nothing_else_matters/NOTES.md) | Metallica | Em | 92 |
| [Otherside](otherside/NOTES.md) | Red Hot Chili Peppers | Am | 123 |
| [Seven Nation Army](seven_nation_army/NOTES.md) | The White Stripes | Em | 124 |
| [Smells Like Teen Spirit](smells_like_teen_spirit/NOTES.md) | Nirvana | Fm | 117 |
| [Something in the Way](something_in_the_way/NOTES.md) | Nirvana | F#m | 105 |
| [Starlight](starlight/NOTES.md) | Muse | B | 122 |
| [Wind of Change](wind_of_change/NOTES.md) | Scorpions | F | 76 |
| [Wonderwall](wonderwall/NOTES.md) | Oasis | F#m | 87 |

## What is in a folder

- **`live.rb`** is the song as Sonic Pi code: the whole band, playing the form
  from start to end.
- **`NOTES.md`** is the song on paper, in German: key, tempo, form, the chords
  bar by bar, the arrangement of each part and any riffs as tabs.

There are no lyrics and no melodies in here, only form and chords. For the
covers, key, tempo and chords were written by an AI from memory and are
checked by ear as I play them, so take them as a starting point, not as a
transcription.

## Playing a song

With Sonic Pi 5 running and a checkout of robostage next to this repo:

```bash
cd robostage
bin/play ../songs/ocean/live.rb
bin/play --stop
```

The form plays through by itself. The commands for repeating a part, moving
on, jumping and ending are at the top of each `live.rb`.

## How the songs get here

robostage writes them. Every time a song changes in its editor, the app
rewrites that song's folder here, and I commit when a version is worth
keeping. Files that start with the line `Exported from robostage` belong to
the app and are overwritten by the next export. Take that line out and the
file is yours: robostage will not touch it again.
