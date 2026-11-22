# Exported from rubostage. The next export overwrites this file;
# to work on it by hand, take this line out first.
#
#   bin/play songs/otherside/live.rb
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

# Otherside — Red Hot Chili Peppers
#
# A groove from rubostage. Key Am, 123 BPM.
# Form: Intro – Verse – Chorus – Verse – Chorus – Bridge – Verse – Chorus – Outro.
#
# use_bpm sits above the live_loops: it is thread-local, and loops inherit
# it when they are created.

use_bpm 123

# Each section once: [bass note, voicing, beats] per chord
sections = [
  [
    [45, [60, 64, 69], 4], # Intro: Am
    [41, [60, 65, 69], 4], # Intro: F
    [36, [60, 64, 67], 4], # Intro: C
    [43, [59, 62, 67], 4], # Intro: G
    [45, [60, 64, 69], 4], # Intro: Am
    [41, [60, 65, 69], 4], # Intro: F
    [36, [60, 64, 67], 4], # Intro: C
    [43, [59, 62, 67], 4], # Intro: G
  ],
  [
    [45, [60, 64, 69], 4], # Verse: Am
    [41, [60, 65, 69], 4], # Verse: F
    [36, [60, 64, 67], 4], # Verse: C
    [43, [59, 62, 67], 4], # Verse: G
    [45, [60, 64, 69], 4], # Verse: Am
    [41, [60, 65, 69], 4], # Verse: F
    [36, [60, 64, 67], 4], # Verse: C
    [43, [59, 62, 67], 4], # Verse: G
    [45, [60, 64, 69], 4], # Verse: Am
    [41, [60, 65, 69], 4], # Verse: F
    [36, [60, 64, 67], 4], # Verse: C
    [43, [59, 62, 67], 4], # Verse: G
    [45, [60, 64, 69], 4], # Verse: Am
    [41, [60, 65, 69], 4], # Verse: F
    [36, [60, 64, 67], 4], # Verse: C
    [43, [59, 62, 67], 4], # Verse: G
  ],
  [
    [41, [60, 65, 69], 4], # Chorus: F
    [36, [60, 64, 67], 4], # Chorus: C
    [38, [62, 65, 69], 4], # Chorus: Dm
    [38, [62, 65, 69], 4], # Chorus: Dm
    [41, [60, 65, 69], 4], # Chorus: F
    [36, [60, 64, 67], 4], # Chorus: C
    [45, [60, 64, 69], 4], # Chorus: Am
    [45, [60, 64, 69], 4], # Chorus: Am
    [41, [60, 65, 69], 4], # Chorus: F
    [36, [60, 64, 67], 4], # Chorus: C
    [38, [62, 65, 69], 4], # Chorus: Dm
    [38, [62, 65, 69], 4], # Chorus: Dm
    [41, [60, 65, 69], 4], # Chorus: F
    [36, [60, 64, 67], 4], # Chorus: C
    [45, [60, 64, 69], 4], # Chorus: Am
    [45, [60, 64, 69], 4], # Chorus: Am
  ],
  [
    [40, [59, 64, 67], 4], # Bridge: Em
    [36, [60, 64, 67], 4], # Bridge: C
    [40, [59, 64, 67], 4], # Bridge: Em
    [36, [60, 64, 67], 4], # Bridge: C
    [40, [59, 64, 67], 4], # Bridge: Em
    [36, [60, 64, 67], 4], # Bridge: C
    [40, [59, 64, 67], 4], # Bridge: Em
    [36, [60, 64, 67], 4], # Bridge: C
  ],
  [
    [45, [60, 64, 69], 4], # Outro: Am
    [41, [60, 65, 69], 4], # Outro: F
    [36, [60, 64, 67], 4], # Outro: C
    [43, [59, 62, 67], 4], # Outro: G
    [45, [60, 64, 69], 4], # Outro: Am
    [41, [60, 65, 69], 4], # Outro: F
    [36, [60, 64, 67], 4], # Outro: C
    [43, [59, 62, 67], 4], # Outro: G
    [45, [60, 64, 69], 4], # Outro: Am
  ]
]

# The order they are played in, as indexes into sections
form = [0, 1, 2, 1, 2, 3, 1, 2, 4]

# Where each form position starts, counted in chords, for the stage
offsets = [0, 8, 24, 40, 56, 72, 80, 96, 112]

# The closing chord: [bass note, voicing]
final = [45, [60, 64, 69]]

set :stage_next, 0
set :stage_again, 0
set :stage_seen, (get[:stage_cmd] || [0])[0]

# Four clicks lead in.
4.times do
  sample :drum_cymbal_closed, amp: 0.8
  sleep 1
end

live_loop :drums do
  pos = sync(:section)[0]
  in_thread do
    if pos < 0
      sample :drum_cymbal_open, amp: 0.6
      sample :drum_bass_hard, amp: 0.9
      stop
    end
    sections[form[pos]].sum { |step| step[2] }.times do |count|
      sample :drum_bass_hard, amp: 0.7 if count.even?
      sample :drum_snare_hard, amp: 0.6 if count.odd?
      sample :drum_cymbal_closed, amp: 0.25
      sleep 0.5
      sample :drum_cymbal_closed, amp: 0.12
      sleep 0.5
    end
  end
end

live_loop :bass do
  pos = sync(:section)[0]
  in_thread do
    use_synth :fm
    if pos < 0
      play final[0], release: 3, amp: 0.6, divisor: 1, depth: 1.2
      stop
    end
    with_fx :lpf, cutoff: 90 do
      sections[form[pos]].each do |root, _voicing, beats|
        (beats * 2).times do
          play root, release: 0.4, amp: 0.55, divisor: 1, depth: 1.2
          sleep 0.5
        end
      end
    end
  end
end

live_loop :comp do
  pos = sync(:section)[0]
  in_thread do
    use_synth :pluck
    if pos < 0
      final[1].each { |n| play n, amp: 0.4, coef: 0.4, release: 3 }
      stop
    end
    with_fx :reverb, room: 0.5, mix: 0.25 do
      sections[form[pos]].each do |_root, voicing, beats|
        beats.times do
          voicing.each do |n|
            play n, amp: 0.35, coef: 0.4
            sleep 0.01
          end
          sleep 1 - 0.01 * voicing.length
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
      play final[1], attack: 0.1, release: 4, amp: 0.3, cutoff: 90
      stop
    end
    with_fx :reverb, room: 0.8, mix: 0.4 do
      sections[form[pos]].each do |_root, voicing, beats|
        play voicing, attack: 0.2, release: beats * 0.95, amp: 0.3, cutoff: 90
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
