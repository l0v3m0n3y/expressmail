# expressmail
api for ilovetempmail.com temprary email app for android/ios
# Example
```nim
import asyncdispatch, expressmail, json
let data = waitFor random_email()
echo data

```

# Launch (your script)
```
nim c -d:ssl -r  your_app.nim
```
