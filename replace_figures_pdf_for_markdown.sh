#!/bin/bash

# looks for pdf figures
dir=figures

for fig in "$dir"/*.pdf
do
  echo "figure: $fig"

  name=`basename $fig .pdf`
  echo "  name: $name"

  jpg=$dir/$name.jpg
  png=$dir/$name.png

  # convert to jpg-version if not available
  if [ -e $jpg ]; then
    echo "  jpg-version exists: $jpg"
  elif [ -e $png ]; then
    echo "  png-version exists: $png"
  else
    echo "  converting to jpg..."
    echo "  name: $jpg"
    convert -density 150 -colorspace rgb $fig $jpg
  fi

  # replace text in markdown
  files=`grep $name.pdf -rl ./*`
  len=${#files[@]}
  #echo "  markdown files: $len"
  #echo "  $files"
  for f in ${files[@]}; do
    if [[ $f == *.md ]]; then
      echo "  $f: replacing $name.pdf with $name.jpg ..."
      sed -i "s/$name.pdf/$name.jpg/g" $f
    fi
  done

  #one-liner:
  #grep $name.pdf -rl ./* | xargs sed -i "s/$name.pdf/$name.jpg/g"

done

echo
echo

# figures directory in USER_MANUAL
dir=USER_MANUAL/figures

for fig in "$dir"/*.pdf
do
  echo "figure: $fig"

  name=`basename $fig .pdf`
  echo "  name: $name"

  jpg=$dir/$name.jpg
  png=$dir/$name.png

  # convert to jpg-version if not available
  if [ -e $jpg ]; then
    echo "  jpg-version exists: $jpg"
  elif [ -e $png ]; then
    echo "  png-version exists: $png"
  else
    echo "  converting to jpg..."
    echo "  name: $jpg"
    convert -density 150 -colorspace rgb $fig $jpg
  fi

done


