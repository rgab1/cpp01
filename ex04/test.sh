#!/bin/bash

echo "hello world, hello 42" > test.txt
./executable test.txt "hello" "hi"
echo "hi world, hi 42" > expected.txt
diff -u test.txt.replace expected.txt && echo "test passed" || echo "test failed"
rm -f test.txt test.txt.replace expected.txt
