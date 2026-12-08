# pico8-handeheld

Like a lot of folks, I've long wanted a "Pico8 machine" -  a small handheld that is dedicated to PICO8. 

After several attempts, I've landed on a stack that feels really polished and clean.  I'm writing up this page to help anyone out who is trying to do something similar.

![video](video.gif)<br>
_sorry for the bad video!_

This repo includes some software and example code.  Feel free to copy/adapt/do whatever you want with it but it's all strictly AS IS (MIT License).

## What I Have Now

* Device with a big square 4" screen that is comfy to hold
* Boots directly into Splore in native Pico8
* Fast startup (9s to pico8 splash, 12s to splore)
* Feels like a Pico8 console, no loose ends
* System config that is available but out-of-the way
* Snappy performance
* Archiving Splore-downloaded ROMs (thanks `minui-pico-8-pak`)
* Syncing BBS favorites list (rolled this myself)
* Sleep support
  * ...almost; it currently [loses sound](https://github.com/josegonzalez/minui-pico-8-pak/issues/150) on wake, requiring a PICO-8 restart

## Hardware & OS

* [RGCubeXX](https://anbernic.com/products/rg-cubexx?variant=50921608642817)
* [BaseOS](https://github.com/pvaibhav/BaseOS)
* [NextUI](https://github.com/LoveRetro/NextUI)
* [minui-pico-8-pak](https://github.com/josegonzalez/minui-pico-8-pak)

Thanks very much to the authors and matintainers of these projects.

## Customizations

I had to make a few small changes to the pico8-pak files.  You can find all of them in this repo

* [`auto.sh`](.userdata/h700/auto.sh) change to launch pico8 in splore automatically
* [`launch.sh`](Emus/h700/PICO.pak/launch.sh) change to ensure the CPU doesn't get throttled
* [pico8 bootlogo](Tools/h700/Bootlogo.pak/720x720/pico8.bmp) (install with Bootlogo pak)

## Downloading BBS Favorites

I also wrote a [`Pico8 Favorites`](Tools/h700/Pico-8%20Favorites.pak/) pak that adds a Tools menu option to download my favorites list from the BBS.  Those files are also in the repo.

Thanks to [`josegonzales`](https://github.com/josegonzalez) for [`minui-presenter`](https://github.com/josegonzalez/minui-presenter) which I use in the pak.

 
  
