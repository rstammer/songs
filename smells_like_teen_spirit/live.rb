# Exported from rubostage. The next export overwrites this file;
# to work on it by hand, take this line out first.
#
#   bin/play songs/smells_like_teen_spirit/live.rb
#
# The form plays through by itself. Commands land at the next section
# boundary; each needs a new first number:
#
#   bin/play -e 'set :stage_cmd, [2, :repeat, nil]'
#   bin/play -e 'set :stage_cmd, [3, :next, nil]'
#   bin/play -e 'set :stage_cmd, [4, :jump, 0]'
#   bin/play -e 'set :stage_cmd, [5, :end, nil]'
#
# To loop the form instead of ending it:
#
#   bin/play -e 'set :stage_loop, true'

# Smells Like Teen Spirit — Nirvana
#
# Arranged from rubostage. Key Fm, 117 BPM.
# Form: Intro – Verse – Pre-Chorus – Chorus – Post-Chorus – Verse – Pre-Chorus – Chorus – Post-Chorus – Solo – Verse – Pre-Chorus – Chorus – Outro.
#
# use_bpm sits above the live_loops: it is thread-local, and loops inherit
# it when they are created.

use_bpm 117

# Each section once: [bass note, voicing, beats] per chord
sections = [
  [
    [41, [60, 65, 69], 2], # Intro: F
    [46, [58, 62, 65], 2], # Intro: Bb
    [44, [60, 63, 68], 2], # Intro: Ab
    [37, [61, 65, 68], 2], # Intro: Db
    [41, [60, 65, 69], 2], # Intro: F
    [46, [58, 62, 65], 2], # Intro: Bb
    [44, [60, 63, 68], 2], # Intro: Ab
    [37, [61, 65, 68], 2], # Intro: Db
    [41, [60, 65, 69], 2], # Intro: F
    [46, [58, 62, 65], 2], # Intro: Bb
    [44, [60, 63, 68], 2], # Intro: Ab
    [37, [61, 65, 68], 2], # Intro: Db
    [41, [60, 65, 69], 2], # Intro: F
    [46, [58, 62, 65], 2], # Intro: Bb
    [44, [60, 63, 68], 2], # Intro: Ab
    [37, [61, 65, 68], 2], # Intro: Db
  ],
  [
    [41, [60, 65, 69], 2], # Verse: F
    [46, [58, 62, 65], 2], # Verse: Bb
    [44, [60, 63, 68], 2], # Verse: Ab
    [37, [61, 65, 68], 2], # Verse: Db
    [41, [60, 65, 69], 2], # Verse: F
    [46, [58, 62, 65], 2], # Verse: Bb
    [44, [60, 63, 68], 2], # Verse: Ab
    [37, [61, 65, 68], 2], # Verse: Db
    [41, [60, 65, 69], 2], # Verse: F
    [46, [58, 62, 65], 2], # Verse: Bb
    [44, [60, 63, 68], 2], # Verse: Ab
    [37, [61, 65, 68], 2], # Verse: Db
    [41, [60, 65, 69], 2], # Verse: F
    [46, [58, 62, 65], 2], # Verse: Bb
    [44, [60, 63, 68], 2], # Verse: Ab
    [37, [61, 65, 68], 2], # Verse: Db
  ],
  [
    [41, [60, 65, 69], 2], # Pre-Chorus: F
    [46, [58, 62, 65], 2], # Pre-Chorus: Bb
    [44, [60, 63, 68], 2], # Pre-Chorus: Ab
    [37, [61, 65, 68], 2], # Pre-Chorus: Db
    [41, [60, 65, 69], 2], # Pre-Chorus: F
    [46, [58, 62, 65], 2], # Pre-Chorus: Bb
    [44, [60, 63, 68], 2], # Pre-Chorus: Ab
    [37, [61, 65, 68], 2], # Pre-Chorus: Db
    [41, [60, 65, 69], 2], # Pre-Chorus: F
    [46, [58, 62, 65], 2], # Pre-Chorus: Bb
    [44, [60, 63, 68], 2], # Pre-Chorus: Ab
    [37, [61, 65, 68], 2], # Pre-Chorus: Db
    [41, [60, 65, 69], 2], # Pre-Chorus: F
    [46, [58, 62, 65], 2], # Pre-Chorus: Bb
    [44, [60, 63, 68], 2], # Pre-Chorus: Ab
    [37, [61, 65, 68], 2], # Pre-Chorus: Db
  ],
  [
    [41, [60, 65, 69], 2], # Chorus: F
    [46, [58, 62, 65], 2], # Chorus: Bb
    [44, [60, 63, 68], 2], # Chorus: Ab
    [37, [61, 65, 68], 2], # Chorus: Db
    [41, [60, 65, 69], 2], # Chorus: F
    [46, [58, 62, 65], 2], # Chorus: Bb
    [44, [60, 63, 68], 2], # Chorus: Ab
    [37, [61, 65, 68], 2], # Chorus: Db
    [41, [60, 65, 69], 2], # Chorus: F
    [46, [58, 62, 65], 2], # Chorus: Bb
    [44, [60, 63, 68], 2], # Chorus: Ab
    [37, [61, 65, 68], 2], # Chorus: Db
    [41, [60, 65, 69], 2], # Chorus: F
    [46, [58, 62, 65], 2], # Chorus: Bb
    [44, [60, 63, 68], 2], # Chorus: Ab
    [37, [61, 65, 68], 2], # Chorus: Db
    [41, [60, 65, 69], 2], # Chorus: F
    [46, [58, 62, 65], 2], # Chorus: Bb
    [44, [60, 63, 68], 2], # Chorus: Ab
    [37, [61, 65, 68], 2], # Chorus: Db
    [41, [60, 65, 69], 2], # Chorus: F
    [46, [58, 62, 65], 2], # Chorus: Bb
    [44, [60, 63, 68], 2], # Chorus: Ab
    [37, [61, 65, 68], 2], # Chorus: Db
    [41, [60, 65, 69], 2], # Chorus: F
    [46, [58, 62, 65], 2], # Chorus: Bb
    [44, [60, 63, 68], 2], # Chorus: Ab
    [37, [61, 65, 68], 2], # Chorus: Db
    [41, [60, 65, 69], 2], # Chorus: F
    [46, [58, 62, 65], 2], # Chorus: Bb
    [44, [60, 63, 68], 2], # Chorus: Ab
    [37, [61, 65, 68], 2], # Chorus: Db
  ],
  [
    [41, [60, 65, 69], 2], # Post-Chorus: F
    [46, [58, 62, 65], 2], # Post-Chorus: Bb
    [44, [60, 63, 68], 2], # Post-Chorus: Ab
    [37, [61, 65, 68], 2], # Post-Chorus: Db
    [41, [60, 65, 69], 2], # Post-Chorus: F
    [46, [58, 62, 65], 2], # Post-Chorus: Bb
    [44, [60, 63, 68], 2], # Post-Chorus: Ab
    [37, [61, 65, 68], 2], # Post-Chorus: Db
    [41, [60, 65, 69], 2], # Post-Chorus: F
    [46, [58, 62, 65], 2], # Post-Chorus: Bb
    [44, [60, 63, 68], 2], # Post-Chorus: Ab
    [37, [61, 65, 68], 2], # Post-Chorus: Db
    [41, [60, 65, 69], 2], # Post-Chorus: F
    [46, [58, 62, 65], 2], # Post-Chorus: Bb
    [44, [60, 63, 68], 2], # Post-Chorus: Ab
    [37, [61, 65, 68], 2], # Post-Chorus: Db
  ],
  [
    [41, [60, 65, 69], 2], # Solo: F
    [46, [58, 62, 65], 2], # Solo: Bb
    [44, [60, 63, 68], 2], # Solo: Ab
    [37, [61, 65, 68], 2], # Solo: Db
    [41, [60, 65, 69], 2], # Solo: F
    [46, [58, 62, 65], 2], # Solo: Bb
    [44, [60, 63, 68], 2], # Solo: Ab
    [37, [61, 65, 68], 2], # Solo: Db
    [41, [60, 65, 69], 2], # Solo: F
    [46, [58, 62, 65], 2], # Solo: Bb
    [44, [60, 63, 68], 2], # Solo: Ab
    [37, [61, 65, 68], 2], # Solo: Db
    [41, [60, 65, 69], 2], # Solo: F
    [46, [58, 62, 65], 2], # Solo: Bb
    [44, [60, 63, 68], 2], # Solo: Ab
    [37, [61, 65, 68], 2], # Solo: Db
    [41, [60, 65, 69], 2], # Solo: F
    [46, [58, 62, 65], 2], # Solo: Bb
    [44, [60, 63, 68], 2], # Solo: Ab
    [37, [61, 65, 68], 2], # Solo: Db
    [41, [60, 65, 69], 2], # Solo: F
    [46, [58, 62, 65], 2], # Solo: Bb
    [44, [60, 63, 68], 2], # Solo: Ab
    [37, [61, 65, 68], 2], # Solo: Db
    [41, [60, 65, 69], 2], # Solo: F
    [46, [58, 62, 65], 2], # Solo: Bb
    [44, [60, 63, 68], 2], # Solo: Ab
    [37, [61, 65, 68], 2], # Solo: Db
    [41, [60, 65, 69], 2], # Solo: F
    [46, [58, 62, 65], 2], # Solo: Bb
    [44, [60, 63, 68], 2], # Solo: Ab
    [37, [61, 65, 68], 2], # Solo: Db
  ],
  [
    [41, [60, 65, 69], 2], # Outro: F
    [46, [58, 62, 65], 2], # Outro: Bb
    [44, [60, 63, 68], 2], # Outro: Ab
    [37, [61, 65, 68], 2], # Outro: Db
    [41, [60, 65, 69], 2], # Outro: F
    [46, [58, 62, 65], 2], # Outro: Bb
    [44, [60, 63, 68], 2], # Outro: Ab
    [37, [61, 65, 68], 2], # Outro: Db
    [41, [60, 65, 69], 2], # Outro: F
    [46, [58, 62, 65], 2], # Outro: Bb
    [44, [60, 63, 68], 2], # Outro: Ab
    [37, [61, 65, 68], 2], # Outro: Db
    [41, [60, 65, 69], 2], # Outro: F
    [46, [58, 62, 65], 2], # Outro: Bb
    [44, [60, 63, 68], 2], # Outro: Ab
    [37, [61, 65, 68], 2], # Outro: Db
    [41, [60, 65, 69], 4], # Outro: F
  ]
]

# The order they are played in, as indexes into sections
form = [0, 1, 2, 3, 4, 1, 2, 3, 4, 5, 1, 2, 3, 6]

# Where each form position starts, counted in chords, for the stage
offsets = [0, 16, 32, 48, 80, 96, 112, 128, 160, 176, 208, 224, 240, 272]

# The closing chord: [bass note, voicing]
final = [41, [60, 65, 68]]

# Per section: which chord sounds on each beat, as an index into its chords
beats_at = [[0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 11, 11, 12, 12, 13, 13, 14, 14, 15, 15], [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 11, 11, 12, 12, 13, 13, 14, 14, 15, 15], [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 11, 11, 12, 12, 13, 13, 14, 14, 15, 15], [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 11, 11, 12, 12, 13, 13, 14, 14, 15, 15, 16, 16, 17, 17, 18, 18, 19, 19, 20, 20, 21, 21, 22, 22, 23, 23, 24, 24, 25, 25, 26, 26, 27, 27, 28, 28, 29, 29, 30, 30, 31, 31], [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 11, 11, 12, 12, 13, 13, 14, 14, 15, 15], [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 11, 11, 12, 12, 13, 13, 14, 14, 15, 15, 16, 16, 17, 17, 18, 18, 19, 19, 20, 20, 21, 21, 22, 22, 23, 23, 24, 24, 25, 25, 26, 26, 27, 27, 28, 28, 29, 29, 30, 30, 31, 31], [0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 11, 11, 12, 12, 13, 13, 14, 14, 15, 15, 16, 16, 16, 16]]

# Per section: energy, swing, guitar part and patterns. Drums are [step,
# velocity] within a bar; bass is [step, interval]; comp is the guitar rhythm.
parts = [
  {energy: 3, swing: 0.0, fill: true, guitar: :power,
   kick: [[0, 1.0], [8, 0.95], [10, 0.7]], snare: [[4, 1.0], [12, 1.0]],
   hat: [[0, 0.8], [2, 0.5], [4, 0.8], [6, 0.5], [8, 0.8], [10, 0.5], [12, 0.8], [14, 0.5]], open_hat: [],
   bass: [[0, 0], [2, 0], [3, 0], [5, 0], [7, 0], [8, 0], [10, 0], [11, 0], [13, 0], [15, 7]], comp: [0, 2, 3, 4, 6, 8, 10, 11, 12, 14], pad: false}, # Intro
  {energy: 1, swing: 0.0, fill: false, guitar: :strum,
   kick: [[0, 1.0], [8, 0.95], [10, 0.7]], snare: [[4, 1.0], [12, 1.0]],
   hat: [[0, 0.8], [2, 0.5], [4, 0.8], [6, 0.5], [8, 0.8], [10, 0.5], [12, 0.8], [14, 0.5]], open_hat: [],
   bass: [[0, 0], [8, 0], [12, 7]], comp: [0, 6, 10], pad: true}, # Verse
  {energy: 2, swing: 0.0, fill: true, guitar: :palm,
   kick: [[0, 1.0], [8, 0.95], [10, 0.7]], snare: [[4, 1.0], [12, 1.0]],
   hat: [[0, 0.8], [2, 0.5], [4, 0.8], [6, 0.5], [8, 0.8], [10, 0.5], [12, 0.8], [14, 0.5]], open_hat: [],
   bass: [[0, 0], [2, 0], [4, 0], [6, 0], [8, 0], [10, 0], [12, 0], [14, 0], [15, 7]], comp: [0, 2, 4, 6, 8, 10, 12, 14], pad: true}, # Pre-Chorus
  {energy: 3, swing: 0.0, fill: true, guitar: :power,
   kick: [[0, 1.0], [8, 0.95], [10, 0.7]], snare: [[4, 1.0], [12, 1.0]],
   hat: [[0, 0.8], [2, 0.5], [4, 0.8], [6, 0.5], [8, 0.8], [10, 0.5], [12, 0.8], [14, 0.5]], open_hat: [],
   bass: [[0, 0], [2, 0], [3, 0], [5, 0], [7, 0], [8, 0], [10, 0], [11, 0], [13, 0], [15, 12]], comp: [0, 2, 3, 4, 6, 8, 10, 11, 12, 14], pad: false}, # Chorus
  {energy: 2, swing: 0.0, fill: true, guitar: :stabs,
   kick: [[0, 1.0], [10, 0.75], [14, 0.6]], snare: [[8, 1.0]],
   hat: [[0, 0.8], [2, 0.5], [4, 0.5], [6, 0.5], [8, 0.8], [10, 0.5], [12, 0.5], [14, 0.5]], open_hat: [],
   bass: [[0, 0], [6, 0], [12, 7]], comp: [0, 6, 12], pad: true}, # Post-Chorus
  {energy: 3, swing: 0.0, fill: true, guitar: :power,
   kick: [[0, 1.0], [8, 0.95], [10, 0.7]], snare: [[4, 1.0], [12, 1.0]],
   hat: [[0, 0.8], [2, 0.5], [4, 0.8], [6, 0.5], [8, 0.8], [10, 0.5], [12, 0.8], [14, 0.5]], open_hat: [],
   bass: [[0, 0], [2, 0], [3, 0], [5, 0], [7, 0], [8, 0], [10, 0], [11, 0], [13, 0], [15, 7]], comp: [0, 2, 3, 4, 6, 8, 10, 11, 12, 14], pad: false}, # Solo
  {energy: 3, swing: 0.0, fill: false, guitar: :power,
   kick: [[0, 1.0], [6, 0.8], [8, 1.0]], snare: [[4, 1.0], [12, 1.0]],
   hat: [[0, 0.9], [2, 0.8], [4, 0.9], [6, 0.8], [8, 0.9], [10, 0.8], [12, 0.9], [14, 0.8]], open_hat: [],
   bass: [[0, 0], [2, 0], [4, 0], [6, 0], [8, 0], [10, 0], [12, 0], [14, 0], [15, 12]], comp: [0, 2, 4, 6, 8, 10, 12, 14], pad: true}, # Outro
]

# Loudness per energy level
levels = [0, 0.4, 0.6, 0.8]

set :stage_next, 0
set :stage_again, 0
set :stage_seen, (get[:stage_cmd] || [0])[0]

# Four clicks lead in.
4.times do
  sample :drum_cymbal_closed, amp: 0.8
  sleep 1
end

# Offbeat eighths (step 2 of every beat) come late by the section's swing.
# Crash and fill mark sixteen-beat phrases: a short section that comes
# round again in a row runs on through them instead of starting over.
live_loop :drums do
  cued = sync(:section)
  pos = cued[0]
  in_thread do
    if pos < 0
      sample :drum_cymbal_hard, amp: 0.7
      sample :drum_heavy_kick, amp: 0.9
      stop
    end
    part = parts[form[pos]]
    level = levels[part[:energy]]
    slots = beats_at[form[pos]].length * 4
    into = (cued[1] || 0) * slots / 4
    phrase_end = slots >= 64 || (into + slots / 4) % 16 == 0
    sample :drum_cymbal_hard, amp: 0.5 * level if part[:energy] > 1 && into % 16 == 0
    slots.times do |slot|
      step = slot % 16
      late = (step % 4 == 2) ? part[:swing] * 0.5 : 0
      time_warp late do
        if part[:fill] && phrase_end && slot >= slots - 8
          # Tom fill over the last two beats, down the kit.
          toms = [:drum_tom_hi_hard, :drum_tom_hi_hard, :drum_tom_mid_hard, :drum_tom_mid_hard,
            :drum_tom_lo_hard, :drum_tom_lo_hard, :drum_snare_hard, :drum_snare_hard]
          sample toms[slot - (slots - 8)], amp: 0.75 * level
        else
          kick = part[:kick].find { |s, _vel| s == step }
          if kick
            sample :drum_bass_hard, amp: 0.85 * kick[1] * level
            sample :drum_heavy_kick, amp: 0.4 * kick[1] * level if part[:energy] == 3
          end
          snare = part[:snare].find { |s, _vel| s == step }
          if snare
            sample :drum_snare_hard, amp: 0.75 * snare[1] * level
            sample :sn_dolf, amp: 0.25 * snare[1] * level if snare[1] > 0.5
          end
          open_hat = part[:open_hat].find { |s, _vel| s == step }
          hat = part[:hat].find { |s, _vel| s == step }
          if open_hat
            sample :drum_cymbal_open, amp: 0.3 * open_hat[1] * level, sustain: 0.1, release: 0.25
          elsif hat
            sample :drum_cymbal_closed, amp: 0.3 * hat[1] * level
          end
        end
      end
      sleep 0.25
    end
  end
end

live_loop :bass do
  pos = sync(:section)[0]
  in_thread do
    use_synth :fm
    if pos < 0
      play final[0], release: 3, amp: 0.6
      stop
    end
    part = parts[form[pos]]
    chords = sections[form[pos]]
    at = beats_at[form[pos]]
    with_fx :lpf, cutoff: [0, 75, 90, 100][part[:energy]] do
      (at.length * 4).times do |slot|
        step = slot % 16
        hit = part[:bass].find { |s, _interval| s == step }
        if hit
          late = (step % 4 == 2) ? part[:swing] * 0.5 : 0
          time_warp late do
            play chords[at[slot / 4]][0] + hit[1], release: 0.3, amp: 0.6 * levels[part[:energy]]
          end
        end
        sleep 0.25
      end
    end
  end
end

# The guitar part: distorted power chords (root, fifth, octave), palm
# mutes, an open strum, short stabs, or nothing. One detuned saw per note
# gives the width a doubled take would; two would overload the engine.
live_loop :comp do
  pos = sync(:section)[0]
  in_thread do
    if pos < 0
      use_synth :pluck
      final[1].each { |n| play n, amp: 0.4, release: 3 }
      stop
    end
    part = parts[form[pos]]
    level = levels[part[:energy]]
    chords = sections[form[pos]]
    at = beats_at[form[pos]]
    dirty = [:power, :palm].include?(part[:guitar])
    with_fx :distortion, distort: 0.85, mix: (dirty ? 1 : 0) do
      with_fx :lpf, cutoff: ((part[:guitar] == :palm) ? 72 : 100) do
        (at.length * 4).times do |slot|
          step = slot % 16
          if part[:comp].include?(step) && part[:guitar] != :none
            root = chords[at[slot / 4]][0]
            voicing = chords[at[slot / 4]][1]
            late = (step % 4 == 2) ? part[:swing] * 0.5 : 0
            time_warp late do
              case part[:guitar]
              when :power, :palm
                hold = (part[:guitar] == :palm) ? 0.12 : 0.45
                use_synth :dsaw
                play [root + 12, root + 19, root + 24], release: hold, amp: 0.25 * level, detune: 0.15
              when :strum
                use_synth :pluck
                voicing.each_with_index do |n, i|
                  time_warp i * 0.02 do
                    play n, amp: 0.4 * level, release: 1
                  end
                end
              when :stabs
                use_synth :pulse
                play voicing, release: 0.15, amp: 0.3 * level
              end
            end
          end
          sleep 0.25
        end
      end
    end
  end
end

live_loop :pad do
  pos = sync(:section)[0]
  in_thread do
    use_synth :dark_ambience
    if pos < 0
      play final[1], attack: 0.1, release: 4, amp: 0.2, cutoff: 90
      stop
    end
    part = parts[form[pos]]
    with_fx :reverb, room: 0.8, mix: 0.4 do
      sections[form[pos]].each do |_root, voicing, beats|
        play voicing, attack: 0.2, release: beats * 0.95, amp: 0.18 * levels[part[:energy]], cutoff: 90 if part[:pad]
        sleep beats
      end
    end
  end
end

# Decides what comes next and cues it. Defined last, so every voice above
# is already waiting on :section when the first cue fires.
live_loop :conductor do
  pos = get[:stage_next]
  cue :section, pos, get[:stage_again]
  
  stop if pos < 0
  sections[form[pos]].each_with_index do |(_root, _voicing, beats), index|
    sleep beats
  end
  following = pos + 1
  cmd = get[:stage_cmd]
  if cmd && cmd[0] != get[:stage_seen]
    set :stage_seen, cmd[0]
    following = pos if cmd[1] == :repeat
    following = cmd[2] if cmd[1] == :jump
    following = -1 if cmd[1] == :end
  end
  following = (get[:stage_loop] ? 0 : -1) if following >= form.length
  set :stage_again, (following >= 0 && form[following] == form[pos]) ? get[:stage_again] + 1 : 0
  set :stage_next, following
end
