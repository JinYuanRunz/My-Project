cc := g++
mainFile := src/main.cpp
imguiSrc := $(wildcard thirdparty/imgui/*.cpp thirdparty/imgui/*.c)

b:
	${cc} ${mainFile} ${imguiSrc} thirdparty/glad/src/glad.c -o main \
	-I./thirdparty/glfw/include/ \
	-L./thirdparty/glfw/lib/ \
	-lglfw3 -lopengl32 -lgdi32 -luser32 -lshell32 \
	-I./thirdparty/glad/include/ \
	-I./thirdparty/glm \
	src/Engine/shaderProgram.cpp \
	src/Engine/VBO.cpp \
	src/Engine/VAO.cpp \
	src/Engine/EBO.cpp \
	src/Engine/Window.cpp \
	src/Engine/shader.cpp \
	-I./thirdparty/imgui/
	./main.exe
