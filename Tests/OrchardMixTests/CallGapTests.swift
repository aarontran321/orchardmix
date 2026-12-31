import OrchardMixCore
import Testing

@Test func callOutlastsADeviceSwitch() {
    var gap = CallGap()
    #expect(gap.remaining(playing: true, listed: false, now: 100) == 0)
    // FaceTime took about 0.35 s to restart on AirPods.
    #expect(gap.remaining(playing: false, listed: true, now: 110) == CallGap.limit)
    #expect(gap.remaining(playing: false, listed: true, now: 110.35) > 0)
    #expect(gap.remaining(playing: true, listed: true, now: 110.36) == 0)
    // The next switch gets the full wait again.
    #expect(gap.remaining(playing: false, listed: true, now: 114) == CallGap.limit)
}

@Test func endedCallLeavesAfterTheGap() {
    var gap = CallGap()
    #expect(gap.remaining(playing: false, listed: true, now: 10) == CallGap.limit)
    // Looking again doesn't start the wait over.
    #expect(gap.remaining(playing: false, listed: true, now: 14) == 1)
    #expect(gap.remaining(playing: false, listed: true, now: 15) == 0)
    #expect(gap.remaining(playing: false, listed: false, now: 16) == 0)
}

@Test func openCallAppWithoutACallIsNotKept() {
    var gap = CallGap()
    #expect(gap.remaining(playing: false, listed: false, now: 1) == 0)
}
