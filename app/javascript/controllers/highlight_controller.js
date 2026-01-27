import { Controller } from '@hotwired/stimulus'

export default class extends Controller {
  static targets = ['card']

  activate(event) {
    this.cardTargets.forEach((card) => {
      card.classList.remove('request-card--active')
    })

    event.currentTarget.classList.add('request-card--active')
  }
}
