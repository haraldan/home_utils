#!/bin/bash

data_path=/mnt/Data/_Mari/Makavakaphone
output_path=/mnt/Data/_Mari/Photos

sudo exiftool -r -P -d "$output_path/%Y/%m/%Y-%m-%d_%H%M%S.%%e" "-filename<createdate" "-filename<datetimeoriginal" $data_path
sudo exiftool -r -P -d "$output_path/wrong_date/%Y/%m/%Y-%m-%d_%H%M%S%%+c.%%e" "-filename<filemodifydate" $data_path


