#!/bin/zsh
# Compress + rename source photos into web-ready assets using macOS sips.
# Longest edge -> 1800px, JPEG quality ~80. HEIC converted to JPEG.
set -e
SRC="$HOME/Desktop/Jas Website"
DST="$HOME/Desktop/jacynthjoyce-site/assets/img"
MAX=1800
Q=80

conv () {
  # conv "<source file>" "<dest path>"
  local in="$1" out="$2"
  sips -s format jpeg -s formatOptions $Q -Z $MAX "$in" --out "$out" >/dev/null 2>&1 \
    && echo "ok  $out" || echo "FAIL $in"
}

# -------- Homepage --------
conv "$SRC/Homepage Photos/Homepage Hero Photo.jpg"            "$DST/homepage/hero.jpg"
conv "$SRC/Homepage Photos/homepage-bio pic.jpg"              "$DST/homepage/bio.jpg"
conv "$SRC/Homepage Photos/homepage-stage.jpg"                "$DST/homepage/stage-1.jpg"
conv "$SRC/Homepage Photos/homepage-stage wave.jpg"          "$DST/homepage/stage-2.jpg"
conv "$SRC/Homepage Photos/Homepage-stage pic.jpg"           "$DST/homepage/stage-3.jpg"
conv "$SRC/Homepage Photos/Homepage-stage pic (front).JPG"   "$DST/homepage/stage-4.jpg"
conv "$SRC/Homepage Photos/Homepage-student assembly.jpg"    "$DST/homepage/assembly.jpg"

# -------- About --------
conv "$SRC/About Page Photos/Dr. Jacynth Joyce-2.jpg"  "$DST/about/portrait.jpg"
conv "$SRC/About Page Photos/Teacher photo.png"         "$DST/about/teacher.jpg"
conv "$SRC/About Page Photos/Coach.JPG"                 "$DST/about/coach.jpg"
conv "$SRC/About Page Photos/Speaker pic.jpg"           "$DST/about/speaker.jpg"
conv "$SRC/About Page Photos/Cosultant pic.jpg"         "$DST/about/consultant.jpg"

# -------- Speaking --------
conv "$SRC/Speaking/Jacynth speaks.jpg"        "$DST/speaking/speaks.jpg"
conv "$SRC/Speaking/graduation speaking.jpg"   "$DST/speaking/graduation.jpg"
conv "$SRC/Speaking/student assembly pic.jpg"  "$DST/speaking/assembly-1.jpg"
conv "$SRC/Speaking/student assembly.jpg"      "$DST/speaking/assembly-2.jpg"

# -------- For Schools --------
conv "$SRC/For Schools Photos/graduation speaking.jpg"                       "$DST/for-schools/graduation.jpg"
conv "$SRC/For Schools Photos/350256084_793830092316464_8589102609514488052_n.png" "$DST/for-schools/group.jpg"

# -------- Media --------
conv "$SRC/Media Press Photos/Dr. Jacynth Joyce-2.jpg" "$DST/media/portrait.jpg"
conv "$SRC/Media Press Photos/Cosultant pic.jpg"        "$DST/media/consultant.jpg"
conv "$SRC/Media Press Photos/homepage-bio pic.jpg"     "$DST/media/bio.jpg"
conv "$SRC/Media Press Photos/HP010101-2.jpg"           "$DST/media/press-1.jpg"
conv "$SRC/Media Press Photos/IMG_0258.jpg"             "$DST/media/press-2.jpg"
conv "$SRC/Media Press Photos/SNTA8568.jpg"             "$DST/media/press-3.jpg"
conv "$SRC/Media Press Photos/SNTA8680.jpg"             "$DST/media/press-4.jpg"

# -------- Shop --------
conv "$SRC/Shop Photos/I-AM-TEACHER_STUDENT_JJOYCE_Mock-Up.jpg" "$DST/shop/teacher-student.jpg"
conv "$SRC/Shop Photos/I-AM-TEEN_JJOYCE_Mock-Up.jpg"            "$DST/shop/teen.jpg"

# -------- Impact (all, numbered in sorted order) --------
i=1
for f in "$SRC/Impact Page Photos/"*.(JPEG|JPG|jpg|HEIC|heic|png|PNG)(N); do
  n=$(printf "%02d" $i)
  conv "$f" "$DST/impact/impact-$n.jpg"
  i=$((i+1))
done

echo "DONE total impact: $((i-1))"
