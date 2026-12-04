#!/bin/bash
code=$(curl -s -o /dev/null -w "%{http_code}" http://localhost)
if [ "$code" = "200" ]; then
    echo "OK"
else 
     echo "FAIL: $code"
     exit 1
fi

