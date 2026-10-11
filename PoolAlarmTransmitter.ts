// BBC micro:bit V2 - floating pool-unit transmitter.
// This is a classroom prototype; tune the thresholds using recorded test data.

const RADIO_GROUP = 99
const ALERT_MESSAGE = "POOL_ALERT"
const TRIGGER_MG = 1150
const RESET_MG = 1080
const SAMPLE_DELAY_MS = 100

radio.setGroup(RADIO_GROUP)
radio.setTransmitPower(7)

let armed = true

basic.forever(function () {
    const movementMg = input.acceleration(Dimension.Strength)

    if (armed && movementMg > TRIGGER_MG) {
        armed = false
        basic.showIcon(IconNames.Surprised)

        // Repeat the short alert burst to reduce the chance a radio packet is missed.
        for (let attempt = 0; attempt < 3; attempt++) {
            radio.sendString(ALERT_MESSAGE)
            basic.pause(100)
        }
    } else if (!armed && movementMg < RESET_MG) {
        armed = true
        basic.clearScreen()
    }

    basic.pause(SAMPLE_DELAY_MS)
})
