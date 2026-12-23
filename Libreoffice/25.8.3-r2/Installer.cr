class Target < ISM::Software

    def prepare
        super

        createSymlink(   target: "src/libreoffice-help-24.8.4.2/helpcontent2",
            path:   "#{buildPath}/helpcontent2",
            type:   :symbolicLinkByOverwrite)
        createSymlink(   target: "src/libreoffice-dictionaries-24.8.4.2/dictionaries",
                    path:   "#{buildPath}/dictionaries",
                    type:   :symbolicLinkByOverwrite)
        createSymlink(   target: "src/libreoffice-translations-24.8.4.2/translations",
                    path:   "#{buildPath}/translations",
                    type:   :symbolicLinkByOverwrite)
    end
    
    def configure
        super

        runLocalTool(name: "Autogen",
                     arguments: "--prefix=/usr                                          \
                                 --sysconfdir=/etc                                       \
                                 --with-vendor=#{systemName}                \
                                 --with-lang=\'en-GB\'                                   \
                                 --with-help                                             \
                                 --with-myspell-dicts                                    \
                                 --without-junit                                         \
                                 --without-system-dicts                                  \
                                 --disable-dconf                                         \
                                 --disable-odk                                           \
                                 --without-java                                          \
                                 --enable-release-build=yes                              \
                                 --enable-python=system                                  \
                                 --with-jdk-home=/opt/jdk                                \
                                 #{option(name: "Cups") ? "--enable-cups" : "--disable-cups"}  \
                                 --with-system-boost                                     \
                                 --with-system-clucene                                   \
                                 --with-system-curl                                      \
                                 --with-system-epoxy                                     \
                                 --with-system-expat                                     \
                                 --with-system-glm                                       \
                                 --with-system-gpgmepp                                   \
                                 --with-system-graphite                                  \
                                 --with-system-harfbuzz                                  \
                                 --with-system-icu                                       \
                                 --with-system-jpeg                                      \
                                 --with-system-lcms2                                     \
                                 --with-system-libatomic_ops                             \
                                 --with-system-libpng                                    \
                                 --with-system-libxml                                    \
                                 --with-system-nss                                       \
                                 --with-system-odbc                                      \
                                 --with-system-openldap                                  \
                                 --with-system-openssl                                   \
                                 --with-system-poppler                                   \
                                 --without-system-postgresql                             \
                                 --with-system-redland                                   \
                                 --with-system-libtiff                                   \
                                 --with-system-libwebp                                   \
                                 --with-system-zlib                                      \
                                 --with-system-libcdr                                    \
                                 --with-system-librevenge                                \
                                 --with-system-libfreehand                               \
                                 --with-system-libzmf                                    \
                                 --with-system-libmspub                                  \
                                 --with-system-cppunit",
                     path: buildPath)
    end

    def build
        super

        runMakeCommand( arguments:  "build",
                    path:       buildPath)
    end
    
    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} distro-pack-install",
                    path:       buildPath)

        replaceFileText(path:       "#{stagedPath}/usr/lib/libreoffice/share/xdg/draw.desktop",
                        text:       "Categories=Office;FlowChart;Graphics;2DGraphics;VectorGraphics;X-Red-Hat-Base;",
                        newText:    "Categories=Office;")

        replaceFileText(path:       "#{stagedPath}/usr/lib/libreoffice/share/xdg/math.desktop",
                        text:       "Categories=Office;Education;Science;Math;X-Red-Hat-Base;",
                        newText:    "Categories=Office;")
    end

    def install
        super

        if option(name: "Desktop-File-Utils")
            runUpdateDesktopDatabaseCommand
        end
    end

end
