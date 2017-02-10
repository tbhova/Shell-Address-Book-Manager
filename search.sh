#!/bin/bash

# prints line matches using awk
awk -f searchForKey.awk -v awk_key="$1" < addressBook.data