CXX      = g++
CXXFLAGS = -std=c++17 -Wall -O2
TARGET   = classroom_analyzer

SRCS = src/main.cpp src/auth.cpp src/admin.cpp src/booking.cpp \
       src/freeslot.cpp src/conflict.cpp src/extraclass.cpp \
       src/roomalloc.cpp src/analyzer.cpp \
       daa/mergesort.cpp daa/binarysearch.cpp \
       daa/graph.cpp daa/greedy.cpp

all: $(TARGET)

$(TARGET): $(SRCS)
	$(CXX) $(CXXFLAGS) -o $(TARGET) $(SRCS)

run: all
	./$(TARGET)

clean:
	rm -f $(TARGET)