import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["input"]

  submit(event) {
    if (event.shiftKey) return
    event.preventDefault()
    if (this.inputTarget.value.trim().length === 0) return
    this.element.requestSubmit()
  }

  submitted() {
    this.injectTyping()
  }

  reset() {
    this.inputTarget.value = ""
    this.inputTarget.focus()
    this.removeTyping()
  }

  injectTyping() {
    const slot = document.getElementById("chat-typing-slot")
    if (!slot) return
    slot.innerHTML = `
      <div class="message-row assistant" id="chat-typing">
        <div class="malu-avatar malu-avatar-sm" aria-hidden="true">M</div>
        <div class="message-bubble">
          <span class="typing"><span></span><span></span><span></span></span>
        </div>
      </div>
    `
  }

  removeTyping() {
    document.getElementById("chat-typing")?.remove()
  }
}
