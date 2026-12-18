# Exported from rubostage. The next export overwrites this file;
# to work on it by hand, take this line out first.
#
#   bin/play songs/ich_mit_brille/live.rb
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

# Ich mit Brille — Nichtseattle
#
# Arranged from rubostage. Key G, 120 BPM.
# Form: Verse – Verse – Verse – Verse – Verse – Verse – Verse – Verse – Verse – Verse – Verse – Verse – Verse – Verse – Verse – Verse – Verse – Verse – Verse – Verse – Verse – Verse – Verse – Verse – Verse – Verse – Verse – Verse – Verse – Verse.
#
# use_bpm sits above the live_loops: it is thread-local, and loops inherit
# it when they are created.

use_bpm 120

# Each section once: [bass note, voicing, beats] per chord
sections = [
  [
    [45, [60, 64, 69], 4], # Verse: Am
    [38, [62, 66, 69], 4], # Verse: D
    [43, [59, 62, 67], 4], # Verse: G
    [36, [60, 64, 67], 4], # Verse: C
  ]
]

# The order they are played in, as indexes into sections
form = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]

# Where each form position starts, counted in chords, for the stage
offsets = [0, 4, 8, 12, 16, 20, 24, 28, 32, 36, 40, 44, 48, 52, 56, 60, 64, 68, 72, 76, 80, 84, 88, 92, 96, 100, 104, 108, 112, 116]

# The closing chord: [bass note, voicing]
final = [43, [59, 62, 67]]

# Per section: which chord sounds on each beat, as an index into its chords
beats_at = [[0, 0, 0, 0, 1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3]]

# Per section: energy, swing, guitar part and patterns. Drums are [step,
# velocity] within a bar; bass is [step, interval]; comp is the guitar rhythm.
parts = [
  {energy: 1, swing: 0.0, fill: false, guitar: :none,
   kick: [[0, 0.8], [10, 0.5]], snare: [[12, 0.7]],
   hat: [[0, 0.45], [2, 0.3], [4, 0.45], [6, 0.3], [8, 0.45], [10, 0.3], [12, 0.45], [14, 0.3]], open_hat: [],
   bass: [[0, 0], [6, 7], [8, 0], [14, 7]], comp: [0, 4, 6, 8, 12, 14], pad: true}, # Verse
]

# Loudness per energy level
levels = [0, 0.4, 0.6, 0.8]

# Per section: the riff from its tab as [length in steps, swing, loudness,
# notes], each note [step, pitch, steps held]; nil where there is no tab.
riffs = [
  [64, 0.0, 0.4, [[0, 45, 12], [0, 52, 8], [0, 57, 8], [0, 60, 6], [4, 64, 6], [6, 60, 2], [8, 52, 8], [8, 57, 8], [8, 60, 8], [10, 64, 10], [12, 47, 2], [14, 48, 14], [16, 50, 16], [16, 57, 8], [16, 62, 6], [20, 66, 6], [22, 62, 2], [24, 57, 8], [24, 62, 8], [26, 66, 10], [28, 47, 2], [30, 45, 14], [32, 43, 30], [32, 50, 8], [32, 55, 8], [32, 59, 6], [36, 67, 6], [38, 59, 2], [40, 50, 8], [40, 55, 8], [40, 59, 8], [42, 67, 10], [44, 45, 2], [46, 47, 2], [48, 48, 12], [48, 52, 8], [48, 55, 8], [48, 60, 6], [52, 64, 6], [54, 60, 2], [56, 52, 8], [56, 55, 8], [56, 60, 8], [58, 64, 6], [60, 47, 4], [62, 43, 2]]], # Verse
]

set :stage_next, 0
set :stage_again, 0
set :stage_seen, (get[:stage_cmd] || [0])[0]

# Four clicks lead in.
4.times do
  sample :drum_cymbal_closed, amp: 0.8
  sleep 1
end

# Offbeat eighths (step 2 of every beat) come late by the section's swing.
# Crash and fill mark four-bar phrases: a short section that comes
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
                use_synth :piano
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
    use_synth :hollow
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

live_loop :riff do
  pos = sync(:section)[0]
  in_thread do
    stop if pos < 0
    riff = riffs[form[pos]]
    if riff
      use_synth :piano
      with_fx :reverb, room: 0.6, mix: 0.3, amp: riff[2] do
        with_fx :lpf, cutoff: 100 do
          (sections[form[pos]].sum { |entry| entry[2] } * 4).times do |slot|
            step = slot % riff[0]
            late = (step % 4 == 2) ? riff[1] * 0.5 : 0
            riff[3].each do |hit_step, pitch, held|
              next unless hit_step == step
              time_warp late do
                if held == 0
                  play pitch, release: 0.05, amp: 0.15
                else
                  play pitch, sustain: held * 0.25, release: 0.5, amp: 0.5
                end
              end
            end
            sleep 0.25
          end
        end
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
