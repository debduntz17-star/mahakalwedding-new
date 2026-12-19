if [ -f "tag-$D.sh" ]; then sh "tag-$D.sh"; else echo "no tag for $D"; fi
rm -f tag-*.sh tag.sh
