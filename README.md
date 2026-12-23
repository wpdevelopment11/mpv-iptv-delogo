# Use the delogo filter to remove IPTV channel logos and prevent screen burn-in

Some types of screens are prone to screen burn-in or image retention.
For example, static images such as TV channel logos can cause image retention on plasma TVs.
Hence, I created this script.

Instead of using the [`delogo`] filter, or in addition to it, you can use the [`crop`] filter to extract a desired rectangle from a video.

## Getting started

Clone the repo and change the working directory to it:

```bash
git clone https://github.com/wpdevelopment11/mpv-iptv-delogo
cd mpv-iptv-delogo
```

Now you are good to go:

> Replace `https://example.com/iptv.m3u8` with the path or URL of your IPTV playlist.
> `--no-hwdec` is passed so filters can be applied.

```bash
mpv --no-hwdec --script=iptv-delogo.lua https://example.com/iptv.m3u8
```

Instead of passing the `--script` option, you can drop `iptv-delogo.lua` into your scripts directory so it's loaded automatically.

Adjust your `input.conf` file to add key bindings for invoking the script:

```bash
# input.conf
d script-message-to iptv_delogo start-crop
D script-message-to iptv_delogo remove-latest
```

By default, the [`delogo`] filter is used. You can now press `d` to hide a channel logo (add a filter) and `D` to show it again (remove the filter).

If you also want to use the [`crop`] filter, add the following configuration:

```bash
# input.conf
c script-message-to iptv_delogo start-crop crop
C script-message-to iptv_delogo remove-latest crop
```

All filters are stored in `~/.local/state/mpv/iptv_delogo.json`.
You can edit this file manually if you want.

[`delogo`]: https://ffmpeg.org/ffmpeg-filters.html#delogo
[`crop`]: https://ffmpeg.org/ffmpeg-filters.html#crop

## Watch a demo

[mpv_iptv_delogo.webm](https://github.com/user-attachments/assets/2179846c-edb2-4ba6-bb4e-9aa555bcaf3c)

## Acknowledges

This script is based on [`crop.lua`](https://github.com/occivink/mpv-scripts/blob/master/scripts/crop.lua) by [occivink](https://github.com/occivink).

## Limitations

* mpv's "watch later" feature should not be used with this script.

* If a channel's URL (not the playlist URL) changes, the script will forget the settings associated with that channel,
  so you may need to adjust the stored configuration manually.
