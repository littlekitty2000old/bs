#!/bin/bash
sudo apt update && sudo apt install -y git
git clone --depth 1 https://github.com/WeirdTreeThing/chromebook-linux-audio
cd chromebook-linux-audio && ./setup-audio
