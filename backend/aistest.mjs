const ws = new WebSocket('wss://ais.openwaters.io/v0/stream')
ws.binaryType = 'arraybuffer'   // data arrives as raw bytes
let count = 0

ws.onopen = () => {
  console.log('connected')
  ws.send(JSON.stringify({
    APIKey: process.env.KEY,
    BoundingBoxes: [[[49, -6], [51.5, 2]]]  // English Channel
  }))
}
ws.onmessage = () => count++    // just count, don't save
ws.onclose = (e) => console.log('closed', e.code, e.reason)

setInterval(() => console.log('messages:', count), 10000)
setTimeout(() => process.exit(), 60000)
