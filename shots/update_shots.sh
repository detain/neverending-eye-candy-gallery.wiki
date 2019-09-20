#!/bin/bash
set -x
IFS="
"
#cp "Image-Gallery-Related-Samples-of-Notable-Quality-with-Features-worthy-of-future-inclusion.md" "Image-Gallery-Related-Samples-of-Notable-Quality-with-Features-worthy-of-future-inclusion-[-SHOTS].md";
for i in $(grep '^\*.*codepen.io/' "Image-Gallery-Related-Samples-of-Notable-Quality-with-Features-worthy-of-future-inclusion.md"); do
        t="$(echo "$i"|cut -d\] -f1|cut -d\[ -f2-)";
        u="$(echo "$i"|cut -d\] -f2-|cut -d\( -f2-|cut -d\) -f1)";
        o="shots/orig/$(echo "$u"|sed s#"^.*/\([^/]*\)/pen/\(.*\)$"#"\1_\2.png"#g)";
        s="shots/$(echo "$u"|sed s#"^.*/\([^/]*\)/pen/\(.*\)$"#"\1_\2.png"#g)";
        g="$u/image/small.png";
	echo "Working on T:${t} U:${u} S:${s}"
	if [ ! -e "$o" ]; then
		curl -L -s -e "$u" -o "$s" "$g" -H "Accept-Language: en-US,en;q=0.5" -H "Upgrade-Insecure-Requests: 1" \
			-H "User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:69.0) Gecko/20100101 Firefox/69.0" \
		&& pngcrush -s "$s" "$o" \
		|| rm -f "$s"
	fi
        #sed s#"${u}"#"${u})\n  \!\[${t}\](${s}"#g -i "Image-Gallery-Related-Samples-of-Notable-Quality-with-Features-worthy-of-future-inclusion-[-SHOTS].md";
	convert "$o" -resize 300x325 "$s"
done
set +x
