import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  activate(event) {
    // Remove active class from all cards
    document.querySelectorAll('.request-card').forEach(card => {
      card.classList.remove('request-card--active')
    })
    
    // Add active class to clicked card
    event.currentTarget.classList.add('request-card--active')
  }
}
