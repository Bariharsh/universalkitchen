urls=(
  "1556910103-1c02745a872f"
  "1556909212-d5b604d0c90d"
  "1595526114101-9669dc60db79"
  "1600585154340-be6161a56a0c"
  "1558904541-efa843a96f09"
  "1556912172-45b7abe8b7e1"
  "1600566753086-00f18efc2291"
  "1600607686527-6fb886090705"
  "1584622650111-993a426fbf0a"
  "1504307651254-35680f356f27"
  "1556911220-e15b29be8c8f"
)
for id in "${urls[@]}"; do
  code=$(curl -s -o /dev/null -w "%{http_code}" -I "https://images.unsplash.com/photo-$id")
  echo "$id: $code"
done
