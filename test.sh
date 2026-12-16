if [ "$(sh app.sh)" = "Hello DevOps" ]; then
  echo "Test passed"
else
  echo "Test failed"
  exit 1
fi
