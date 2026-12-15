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
    assert false, "cannot be here";
};

digits = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0];

print("Writing Digits");

// prints each digit upto 9
for (d in digits) {
    print(d);
    for (c in digits) {
        c = c + 1;
    };
};

// should be all 10
for (d in digits) {
    assert d == 10, "digits should all be 10";
    print(d);
};

print("Capturing Digits");

function captureLoopVariable(integer) {
    return function(a) { return a + integer; };
};

a = captureLoopVariable(-1);

for (x in digits) {
    // captures 10 each time (x == 10 since every element in digits == 10)
    assert d == 10, "digits should all be 10";
    a = captureLoopVariable(x);
};

for (y in digits) {
    print(a(y));
    assert a(y) == 20, "result of the function of digits should all be 20";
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

assert hi == "hallo world!", "string should have been written into";

for (c in hi) {
    if (c == "l") {
        c = "o";
    };

    if (c == "r") {
        c = "bee";
    };
};

assert hi == "haooo wobeeod!", "string should have been written into";

for (c in hi) {
    print(c);
};

print("checking literals");

for (x in [1, 2, 3, 4, 5]) {
    print(x);
};

notDoubled = [-1, -1, -1, -1, -1];
doubledList = [-1, -1, -1, -1, -1];
i = 0;

for (x in [1, 2, 3, 4, 5]) {
    notDoubled[i] = x;

    x = 2 * x;
    print(x);

    doubledList[i] = x;
    i = i + 1;
};

assert notDoubled  == [1, 2, 3, 4, 5], "list should have been copied to";
assert doubledList == [2, 4, 6, 8, 10], "list should have been copied to";

for (char in "apples are very scrumptious") {
    print(char);
};

for (char in "apples are very scrumptious") {
    if (char == "p") {
        char = "qq";
    };
    print(char);
};

for (char in "apples are very scrumptious") {
    if (char == "a") {
        char = "aa";
    };
    if (char == "o") {
        char = "ooo";
    };
    print(char);
};

apples = "apples are very scrumptious";

print("performing continue and break");

for (char in apples) {
    if (char == "a") {
        continue;
    };
    if (char == "p") {
        char = "ppp";
    };
    if (char == "o") {
        char = "ooo";
    };
    if (char == "u") {
        break;
        assert false, "cannot be here";
    };
    if (char == "t") {
        assert false, "cannot be here";
    };
    print(char);
};

print(apples);
assert apples == "apppppples are very scrumptious", "list not properly written to"; 
// note that o and p in scrumptious are not tripled here

for (char in apples) {
    print(char);
};

print("performing return");

function searchForS (s) {
    for (char in s) {
        if (char == "s") {
            return char;
        };
    };

    return 0;
};

pear = "pear";

print(searchForS(apples));
assert searchForS(apples) == "s", "s in variable";
print(searchForS(pear));
assert searchForS(pear) == 0, "no s in variable";
print(searchForS("apples"));
assert searchForS("apples") == "s", "s in literal";
print(searchForS("apple"));
assert searchForS("apple") == 0, "no s in literal";

print("performing exit");

for (char in apples) {
    if (char == "s") {
        assert false, "cannot be here";
    };
    if (char == "e") {
        exit(1);
    };
    print(char);
};

assert false, "cannot be here";