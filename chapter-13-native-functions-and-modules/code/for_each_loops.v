list = [1, 2, 3];
empty = [];
big = [9, 9, 9, 9, 9, 9, 9, 9];

print("Reading List");

for (x in list) {
    print(x);
};
text = [1, "bee", "c", "dee", 1];

for (t in text) {
    print(t);
};

digits = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0];

print("Empty Collection");

for (e in empty) {
    print("WHY AM I HERE");
};

print("Writing Digits");

for (d in digits) {
    for (c in digits) {
        c = c + 1;
    };
    print(d);
};

print("Capturing Digits");

function captureLoopVariable(integer) {
    return function(a) { return a + integer; };
};

a = captureLoopVariable(-10000);

for (x in digits) {
    a = captureLoopVariable(x);
};

for (y in digits) {
    print(a(y));
};

print("strings");

hi = "hello world!";

for (c in hi) {
    print(c);
}