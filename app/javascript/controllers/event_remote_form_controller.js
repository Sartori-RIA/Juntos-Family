import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [ "remoteInput", "meetSection", "meetToggle", "meetingUrlField" ]
  static values = { calendar: Boolean }

  connect() {
    this.toggle()
    this.toggleMeet()
  }

  toggle() {
    const remote = this.remoteInputTarget.checked
    this.meetSectionTarget.classList.toggle("hidden", !remote)

    if (!remote && this.hasMeetToggleTarget) {
      this.meetToggleTarget.checked = false
      this.toggleMeet()
    }
  }

  toggleMeet() {
    if (!this.hasMeetToggleTarget || !this.hasMeetingUrlFieldTarget) return

    const autoMeet = this.meetToggleTarget.checked
    this.meetingUrlFieldTarget.classList.toggle("hidden", autoMeet)
  }
}
