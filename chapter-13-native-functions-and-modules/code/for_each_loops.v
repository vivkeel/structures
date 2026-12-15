list = [1, 2, 3];
empty = [];

print("Reading List");

for (x in list) {
    print(x);
};
text = [1, "bee", "c", "dee", 1];

for (t in text) {
    print(t);
};

print("Empty Collection");

for (e in empty) {
    print("WHY AM I HERE");
};

digits = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0];

print("Writing Digits");

// prints each digit upto 10
for (d in digits) {
    print(d);
    for (c in digits) {
        c = c + 1;
    };
};

// should be all 11
for (d in digits) {
    print(d);
};

print("Capturing Digits");

function captureLoopVariable(integer) {
    return function(a) { return a + integer; };
};

a = captureLoopVariable(-1);

for (x in digits) {
    // captures 11 each time (x == 11 since every element in digits == 11)
    a = captureLoopVariable(x);
};

for (y in digits) {
    print(a(y));
};

print("strings");
print("reading string");

hi = "hello world!";

for (c in hi) {
    print(c);
};

print("writing into string");

for (c in hi) {
    if (c == "e") {
        c = "a";
    };

    print(c);
};

for (c in hi) {
    if (c == "l") {
        c = "o";
    };

    if (c == "r") {
        c = "bee";
    };
};

for (c in hi) {
    print(c);
};

print("checking literals");

for (x in [1, 2, 3, 4, 5]) {
    print(x);
};

for (x in [1, 2, 3, 4, 5]) {
    x = 2 * x;
    print(x);
};

for (char in "apples are very scrumptious") {
    print(char);
};

for (char in "apples are very scrumptious") {
    if (char == "p") {
        char = "qq";
    };
    print(char);
};