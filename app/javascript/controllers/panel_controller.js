import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  connect() {
    this.element.style.opacity = "1"
    this.element.style.transform = "translateX(100%)"
    
    setTimeout(() => {
      this.element.style.transition = "transform 0.3s ease"
      this.element.style.transform = "translateX(0)"
    }, 10)
    
    this.handleKeydown = this.handleKeydown.bind(this)
    document.addEventListener("keydown", this.handleKeydown)
  }
  
  disconnect() {
    document.removeEventListener("keydown", this.handleKeydown)
  }
  
  handleKeydown(event) {
    if (event.key === "Escape") {
      this.close()
    }
  }
  
  close() {
    const frame = document.getElementById("review_panel")
    this.element.style.transform = "translateX(100%)"
    
    setTimeout(() => {
      frame.innerHTML = ""
    }, 300)
  }
}
