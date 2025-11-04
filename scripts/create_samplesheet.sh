#!/bin/bash

paste <(cut -f1 map.txt) <(cat file) <(awk '{print "ref/" $2 ".fa"}' map.txt) > samplesheet.tsv
