CXX = g++
CXXFLAGS = -Wall -Wextra -std=c++17 -I.
LDFLAGS = -L.
LIBS = -lcalc

EXECUTABLE = calculator
LIBRARY = libcalc.a

SOURCES_LIB = add.cpp
SOURCES_EXEC = main.cpp
OBJECTS_LIB = $(SOURCES_LIB:.cpp=.o)
OBJECTS_EXEC = $(SOURCES_EXEC:.cpp=.o)

all: $(EXECUTABLE)

$(EXECUTABLE): $(OBJECTS_EXEC) $(LIBRARY)
	$(CXX) $(CXXFLAGS) $(OBJECTS_EXEC) -o $(EXECUTABLE) $(LDFLAGS) $(LIBS)

$(LIBRARY): $(OBJECTS_LIB)
	ar rcs $(LIBRARY) $(OBJECTS_LIB)

%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

clean:
	rm -f $(EXECUTABLE) $(LIBRARY) $(OBJECTS_LIB) $(OBJECTS_EXEC)

.PHONY: all clean
