LOCAL_PATH := $(call my-dir)

# libglmark2-matrix
include $(CLEAR_VARS)
LOCAL_MODULE := libglmark2-matrix
LOCAL_CFLAGS := -DGLMARK2_USE_GLESv2 -Werror -Wall -Wextra -Wnon-virtual-dtor -Wno-error=unused-parameter -std=c++17 -fexceptions
LOCAL_C_INCLUDES := $(LOCAL_PATH)/src/libmatrix \
                    $(LOCAL_PATH)/src \
                    $(LOCAL_PATH)/src/glad/include
LOCAL_SRC_FILES := src/libmatrix/log.cc \
                   src/libmatrix/mat.cc \
                   src/libmatrix/program.cc \
                   src/libmatrix/shader-source.cc \
                   src/libmatrix/util.cc
include $(BUILD_STATIC_LIBRARY)

# libglmark2-png
include $(CLEAR_VARS)
LOCAL_MODULE := libglmark2-png
LOCAL_CFLAGS := -Werror -Wall -Wextra -Wnon-virtual-dtor -Wno-error=unused-parameter -Wno-self-assign
LOCAL_C_INCLUDES := $(LOCAL_PATH)/src/libpng
LOCAL_SRC_FILES := src/libpng/png.c \
                   src/libpng/pngerror.c \
                   src/libpng/pngget.c \
                   src/libpng/pngmem.c \
                   src/libpng/pngpread.c \
                   src/libpng/pngread.c \
                   src/libpng/pngrio.c \
                   src/libpng/pngrtran.c \
                   src/libpng/pngrutil.c \
                   src/libpng/pngset.c \
                   src/libpng/pngtrans.c \
                   src/libpng/pngwio.c \
                   src/libpng/pngwrite.c \
                   src/libpng/pngwtran.c \
                   src/libpng/pngwutil.c
include $(BUILD_STATIC_LIBRARY)



# libglmark2-ideas
include $(CLEAR_VARS)
LOCAL_MODULE := libglmark2-ideas
LOCAL_CFLAGS := -DGLMARK2_USE_GLESv2 -Werror -Wall -Wextra -Wnon-virtual-dtor -Wno-error=unused-parameter -std=c++17 -fexceptions
LOCAL_C_INCLUDES := $(LOCAL_PATH)/src/scene-ideas \
                    $(LOCAL_PATH)/src \
                    $(LOCAL_PATH)/src/libmatrix \
                    $(LOCAL_PATH)/src/glad/include
LOCAL_SRC_FILES := src/scene-ideas/a.cc \
                   src/scene-ideas/d.cc \
                   src/scene-ideas/e.cc \
                   src/scene-ideas/i.cc \
                   src/scene-ideas/lamp.cc \
                   src/scene-ideas/logo.cc \
                   src/scene-ideas/m.cc \
                   src/scene-ideas/n.cc \
                   src/scene-ideas/o.cc \
                   src/scene-ideas/s.cc \
                   src/scene-ideas/splines.cc \
                   src/scene-ideas/t.cc \
                   src/scene-ideas/table.cc
include $(BUILD_STATIC_LIBRARY)

# Main glmark2 library
include $(CLEAR_VARS)
LOCAL_MODULE := glmark2-android
LOCAL_STATIC_LIBRARIES := libglmark2-matrix libglmark2-png libglmark2-ideas
LOCAL_CFLAGS := -DGLMARK_DATA_PATH="" -DGLMARK_VERSION="\"2023.01\"" \
                 -DGLMARK2_USE_GLESv2 -Werror -Wall -Wextra -Wno-error=unused-parameter \
                 -D_POSIX_SOURCE -DNO_GZIP -DNO_JPEG
LOCAL_CPPFLAGS := -std=c++17 -fexceptions -Wnon-virtual-dtor
LOCAL_LDLIBS := -llog -landroid
LOCAL_C_INCLUDES := $(LOCAL_PATH)/src \
                      $(LOCAL_PATH)/src/libmatrix \
                      $(LOCAL_PATH)/src/scene-ideas \
                      $(LOCAL_PATH)/src/scene-terrain \
                      $(LOCAL_PATH)/src/libpng \
                      $(LOCAL_PATH)/src/zlib \
                      $(LOCAL_PATH)/src/glad/include
LOCAL_SRC_FILES := src/android.cpp \
                   src/benchmark-collection.cpp \
                   src/benchmark.cpp \
                   src/canvas-android.cpp \
                   src/canvas-generic.cpp \
                   src/gl-headers.cpp \
                   src/gl-state-egl.cpp \
                   src/gl-visual-config.cpp \
                   src/image-reader.cpp \
                   src/main-loop.cpp \
                   src/mesh.cpp \
                   src/model.cpp \
                   src/options.cpp \
                   src/results-file.cpp \
                   src/scene-buffer.cpp \
                   src/scene-build.cpp \
                   src/scene-bump.cpp \
                   src/scene-clear.cpp \
                   src/scene-conditionals.cpp \
                   src/scene-default-options.cpp \
                   src/scene-desktop.cpp \
                   src/scene-effect-2d.cpp \
                   src/scene-function.cpp \
                   src/scene-grid.cpp \
                   src/scene-ideas.cpp \
                   src/scene-jellyfish.cpp \
                   src/scene-loop.cpp \
                   src/scene-pulsar.cpp \
                   src/scene-refract.cpp \
                   src/scene-shading.cpp \
                   src/scene-shadow.cpp \
                                       src/scene-terrain.cpp \
                    src/scene-terrain/base-renderer.cpp \
                    src/scene-terrain/blur-renderer.cpp \
                    src/scene-terrain/copy-renderer.cpp \
                    src/scene-terrain/luminance-renderer.cpp \
                    src/scene-terrain/normal-from-height-renderer.cpp \
                    src/scene-terrain/overlay-renderer.cpp \
                    src/scene-terrain/renderer-chain.cpp \
                    src/scene-terrain/simplex-noise-renderer.cpp \
                    src/scene-terrain/terrain-renderer.cpp \
                    src/scene-terrain/texture-renderer.cpp \
                    src/scene-texture.cpp \
                    src/scene.cpp \
                    src/shared-library.cpp \
                    src/text-renderer.cpp \
                    src/texture.cpp \
                   src/glad/src/egl.c \
                   src/glad/src/gles2.c \
                                       src/zlib/adler32.c \
                    src/zlib/compress.c \
                    src/zlib/crc32.c \
                    src/zlib/deflate.c \
                    src/zlib/infback.c \
                    src/zlib/inffast.c \
                    src/zlib/inflate.c \
                    src/zlib/inftrees.c \
                    src/zlib/trees.c \
                    src/zlib/uncompr.c \
                    src/zlib/zutil.c
include $(BUILD_SHARED_LIBRARY)
