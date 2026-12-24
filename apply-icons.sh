#!/usr/bin/env bash
set -e
RES=android/app/src/main/res

# обычные и круглые иконки всех плотностей
for pair in mdpi:48 hdpi:72 xhdpi:96 xxhdpi:144 xxxhdpi:192; do
  name=${pair%%:*}
  size=${pair##*:}
  cp "icons/ic_launcher_${size}.png" "$RES/mipmap-${name}/ic_launcher.png"
  cp "icons/ic_launcher_${size}.png" "$RES/mipmap-${name}/ic_launcher_round.png"
done

# адаптивная иконка (foreground) на все плотности
for name in mdpi hdpi xhdpi xxhdpi xxxhdpi; do
  cp "icons/ic_launcher_foreground_432.png" "$RES/mipmap-${name}/ic_launcher_foreground.png"
done

# описание адаптивной иконки и цвет фона
cp icons/adaptive_ic_launcher.xml "$RES/mipmap-anydpi-v26/ic_launcher.xml"
cp icons/adaptive_ic_launcher.xml "$RES/mipmap-anydpi-v26/ic_launcher_round.xml"
cp icons/ic_launcher_background.xml "$RES/values/ic_launcher_background.xml"

echo "Icons applied."
