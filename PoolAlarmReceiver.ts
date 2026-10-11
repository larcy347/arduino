// BBC micro:bit V2 - indoor receiver.
// P0 drives an NPN transistor through a 1 kOhm resistor; it does not power
// the external buzzer directly. See PoolAlarmViewer.html for the wiring diagram.

const RADIO_GROUP = 99
const ALERT_MESSAGE = "POOL_ALERT"
const BUZZER_PIN = DigitalPin.P0

radio.setGroup(RADIO_GROUP)
pins.digitalWritePin(BUZZER_PIN, 0)

let alarmActive = false

radio.onReceivedString(function (receivedString: string) {
    if (receivedString == ALERT_MESSAGE) {
        alarmActive = true
        basic.showIcon(IconNames.Skull)
    }
})

input.onButtonPressed(Button.A, function () {
    alarmActive = false
    pins.digitalWritePin(BUZZER_PIN, 0)
    basic.clearScreen()
})

basic.forever(function () {
    if (alarmActive) {
        pins.digitalWritePin(BUZZER_PIN, 1)
        basic.pause(500)
        pins.digitalWritePin(BUZZER_PIN, 0)
        basic.pause(250)
    } else {
        pins.digitalWritePin(BUZZER_PIN, 0)
        basic.pause(50)
    }
})
