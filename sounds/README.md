# Sounds

- `warning.wav` and `warning-plain.wav`: made on a Mac with [phonon-31m-en](https://huggingface.co/gradium/phonon-31m-en) and its voice Preston, both Apache 2.0. The speech is synthetic. To make another, with any voice from `uvx ptts --list-voices`:

      uvx ptts --lang en --quant q8 --seed 7 --voice Preston "No touchy! This laptop is locked and guarded. Your photo has been saved." -o warning.wav

  If it takes longer than 5.8 seconds, raise `SAYING` in `voice.blood`, or the alarm starts before it ends.
- `alarm.wav`: two tones, made for No Touchy.
