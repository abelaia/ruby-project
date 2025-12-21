// application.js
import "@hotwired/turbo-rails"
import "popper"
import "bootstrap"

// Инициализация всех компонентов Bootstrap
document.addEventListener('turbo:load', function() {
  // Инициализация всплывающих подсказок
  var tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'))
  var tooltipList = tooltipTriggerList.map(function (tooltipTriggerEl) {
    return new bootstrap.Tooltip(tooltipTriggerEl)
  })
  
  // Инициализация popover
  var popoverTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="popover"]'))
  var popoverList = popoverTriggerList.map(function (popoverTriggerEl) {
    return new bootstrap.Popover(popoverTriggerEl)
  })
})

// Плавный скролл
document.addEventListener('click', function(e) {
  if (e.target.matches('a[href^="#"]') || e.target.closest('a[href^="#"]')) {
    e.preventDefault()
    const target = document.querySelector(e.target.getAttribute('href'))
    if (target) {
      target.scrollIntoView({ behavior: 'smooth' })
    }
  }
})

// Обновление количества товара в корзине с debounce
let updateTimeout
document.addEventListener('input', function(e) {
  if (e.target.matches('.quantity-input')) {
    clearTimeout(updateTimeout)
    updateTimeout = setTimeout(() => {
      e.target.closest('form').submit()
    }, 1000)
  }
})

// Анимация добавления в корзину
document.addEventListener('turbo:submit-end', function(event) {
  const form = event.target
  if (form.action.includes('add_item')) {
    if (event.detail.success) {
      // Можно добавить анимацию
      const button = form.querySelector('button')
      if (button) {
        button.innerHTML = '<i class="bi bi-check2"></i> Добавлено'
        button.classList.add('btn-success')
        setTimeout(() => {
          button.innerHTML = 'В корзину'
          button.classList.remove('btn-success')
        }, 2000)
      }
    }
  }
})