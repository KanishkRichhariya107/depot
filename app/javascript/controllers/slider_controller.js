import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="slider"
export default class extends Controller {
  static targets = ["slide", "counter"]
  connect() {       
    this.index = 0
    this.show()
  }

  next() {
    this.index = (this.index + 1) % this.slideTargets.length
    this.show()
  }

  previous() {
    this.index = (this.index - 1 + this.slideTargets.length) % this.slideTargets.length
    this.show()
  }

  show() {
    this.slideTargets.forEach((slide, i) => { slide.hidden = i !== this.index })
    if (this.hasCounterTarget) {
      this.counterTarget.textContent = `${this.index + 1} / ${this.slideTargets.length}`
    }
  }
}
