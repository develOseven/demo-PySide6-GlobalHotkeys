demo-PySide6-GlobalHotkeys-x86_64.AppImage: deployment/main.bin runtime-x86_64 data/demo-PySide6-GlobalHotkeys.desktop data/demo-PySide6-GlobalHotkeys.svg
	@mkdir AppDir/
	@cp -t AppDir/ data/demo-PySide6-GlobalHotkeys.{desktop,svg}
	@mv -T deployment/main.bin AppDir/AppRun
	appimagetool AppDir/ --runtime-file runtime-x86_64
	@rm -rf AppDir/

runtime-x86_64:
	wget https://github.com/AppImage/type2-runtime/releases/download/continuous/runtime-x86_64

deployment/main.bin:
	nuitka main.py \
		--follow-imports \
		--enable-plugin=pyside6 \
		--output-dir=deployment \
		--quiet \
		--noinclude-qt-translations \
		--static-libpython=no \
		--clang \
		--onefile \
		--noinclude-dlls=*.cpp.o \
		--noinclude-dlls=*.qsb \
		--linux-icon=data/demo-PySide6-GlobalHotkeys.svg \
		--include-qt-plugins=platforminputcontexts
