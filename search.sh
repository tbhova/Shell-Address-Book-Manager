#!/bin/bash

awk -f searchForKey.awk -v awk_key="$1" < addressBook.data