import { Controller } from "@hotwired/stimulus"

const DEFAULT_CENTER = [-14.235, -51.9253] // centro geográfico do Brasil
const DEFAULT_ZOOM = 4
const MAX_LIST = 20

const PIN_SVG = `
  <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 32 42" width="32" height="42" style="filter: drop-shadow(0 2px 2px rgba(0,0,0,.35))">
    <path d="M16 0C7.2 0 0 7 0 15.7 0 27 16 42 16 42s16-15 16-26.3C32 7 24.8 0 16 0z" fill="#B01E24"/>
    <circle cx="16" cy="15.5" r="6" fill="#fff"/>
  </svg>`

export default class extends Controller {
  static targets = ["canvas", "list", "query", "status"]
  static values = { pointsUrl: String, searchUrl: String }

  connect() {
    this.map = L.map(this.canvasTarget, { zoomControl: false }).setView(DEFAULT_CENTER, DEFAULT_ZOOM)
    L.control.zoom({ position: "bottomright" }).addTo(this.map)
    this.origin = null
    this.icon = L.divIcon({
      className: "",
      html: PIN_SVG,
      iconSize: [32, 42],
      iconAnchor: [16, 42],
      popupAnchor: [0, -38]
    })

    L.tileLayer("https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png", {
      maxZoom: 18,
      attribution: "&copy; colaboradores do OpenStreetMap"
    }).addTo(this.map)

    this.entries = []
    this.loadPoints()
  }

  disconnect() {
    if (this.map) this.map.remove()
  }

  // Carrega todos os núcleos uma única vez: os pinos ficam sempre no mapa e a
  // lista mostra apenas os que estão na área visível.
  async loadPoints() {
    const response = await fetch(this.pointsUrlValue, { headers: { Accept: "application/json" } })
    if (!response.ok) return
    // A API devolve latitude/longitude como texto; o Leaflet exige números.
    const points = (await response.json()).map((point) => ({
      ...point,
      latitude: Number(point.latitude),
      longitude: Number(point.longitude)
    }))

    this.entries = points.map((point) => {
      const marker = L.marker([point.latitude, point.longitude], { icon: this.icon }).addTo(this.map)
      marker.bindPopup(this.popupHtml(point))
      return { point, marker }
    })

    this.map.on("moveend", () => this.renderList())
    if (this.entries.length > 0) {
      const bounds = L.latLngBounds(this.entries.map(({ point }) => [point.latitude, point.longitude]))
      this.map.fitBounds(bounds, { padding: [60, 60], maxZoom: 6 })
    }
    this.renderList()
  }

  renderList() {
    const bounds = this.map.getBounds()
    const ref = this.origin || [this.map.getCenter().lat, this.map.getCenter().lng]

    const visible = this.entries
      .filter(({ point }) => bounds.contains([point.latitude, point.longitude]))
      .map((entry) => ({ ...entry, km: this.distanceKm(ref, [entry.point.latitude, entry.point.longitude]) }))
      .sort((x, y) => x.km - y.km)

    this.listTarget.innerHTML = ""

    if (visible.length === 0) {
      this.listTarget.innerHTML = '<li class="p-4 text-sm text-gray-500">Nenhum núcleo nesta área. Afaste o mapa ou faça uma busca.</li>'
      return
    }

    const shown = visible.slice(0, MAX_LIST)
    shown.forEach(({ point, marker }) => {
      const li = document.createElement("li")
      li.className = "flex gap-3 p-4 hover:bg-brand-50 cursor-pointer transition-colors"
      li.innerHTML = `
        ${this.avatarHtml(point)}
        <div class="min-w-0 flex-1">
          <div class="flex items-baseline justify-between gap-2">
            <p class="truncate font-semibold text-gray-900">${this.escape(point.city)} - ${this.escape(point.state)}${point.country && !this.isBrazil(point.country) ? `, ${this.escape(point.country)}` : ""}</p>
            ${this.distanceHtml(point)}
          </div>
          <p class="truncate text-sm text-gray-600">${this.escape(point.address)}</p>
          <p class="text-sm text-gray-500">${this.escape(point.teacher_name)}</p>
          ${this.whatsappHtml(point)}
        </div>
      `
      li.addEventListener("click", () => {
        this.map.setView([point.latitude, point.longitude], 15)
        marker.openPopup()
      })
      this.listTarget.appendChild(li)
    })

    const footer = document.createElement("li")
    footer.className = "px-4 py-2 text-xs text-gray-500 bg-gray-50"
    footer.textContent = visible.length > shown.length
      ? `Mostrando ${shown.length} de ${visible.length} núcleos nesta área. Aproxime o mapa para ver os outros.`
      : `${visible.length} ${visible.length === 1 ? "núcleo" : "núcleos"} nesta área`
    this.listTarget.appendChild(footer)
  }

  avatarHtml(point) {
    if (point.photo_url) {
      return `<img src="${point.photo_url}" alt="" class="h-12 w-12 shrink-0 rounded-full object-cover" />`
    }
    const initial = this.escape((point.teacher_name || "?").trim().charAt(0).toUpperCase())
    return `<div class="flex h-12 w-12 shrink-0 items-center justify-center rounded-full bg-brand-100 text-lg font-bold text-brand-700">${initial}</div>`
  }

  distanceHtml(point) {
    if (!this.origin) return ""
    const km = this.distanceKm(this.origin, [point.latitude, point.longitude])
    const label = km < 10 ? km.toFixed(1).replace(".", ",") : Math.round(km).toString()
    return `<span class="shrink-0 text-xs font-medium text-brand-700">a ${label} km</span>`
  }

  whatsappHtml(point) {
    const raw = (point.phone || "").trim()
    const digits = raw.replace(/\D/g, "")
    const brazil = ["brasil", "brazil", "br"].includes((point.country || "").trim().toLowerCase())

    let number = null
    if (raw.startsWith("+") || raw.startsWith("00")) {
      number = raw.startsWith("00") ? digits.slice(2) : digits // já traz o código do país
    } else if (brazil && digits.length >= 10) {
      number = digits.startsWith("55") && digits.length > 11 ? digits : `55${digits}`
    }
    if (!number || number.length < 8) return ""

    return `<a href="https://wa.me/${number}" target="_blank" rel="noopener"
               onclick="event.stopPropagation()"
               class="mt-2 inline-flex items-center gap-1 rounded-full bg-green-600 px-3 py-1 text-xs font-semibold text-white hover:bg-green-700">WhatsApp</a>`
  }

  isBrazil(country) {
    return ["brasil", "brazil", "br"].includes(country.trim().toLowerCase())
  }

  distanceKm([lat1, lng1], [lat2, lng2]) {
    const rad = (d) => (d * Math.PI) / 180
    const a = Math.sin(rad(lat2 - lat1) / 2) ** 2 +
      Math.cos(rad(lat1)) * Math.cos(rad(lat2)) * Math.sin(rad(lng2 - lng1) / 2) ** 2
    return 6371 * 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a))
  }

  popupHtml(point) {
    const photo = point.photo_url
      ? `<img src="${point.photo_url}" class="w-full h-24 object-cover rounded mb-2" />`
      : ""
    return `
      <div class="text-sm">
        ${photo}
        <p class="font-semibold">${this.escape(point.teacher_name)}</p>
        <p>${this.escape(point.address)}</p>
        ${point.phone ? `<p>Tel: ${this.escape(point.phone)}</p>` : ""}
        <a href="${point.show_url}" class="text-brand-700 underline">Ver detalhes</a>
      </div>
    `
  }

  async search(event) {
    event.preventDefault()
    const query = this.queryTarget.value.trim()
    if (!query) return

    this.setStatus("")

    const response = await fetch(`${this.searchUrlValue}?q=${encodeURIComponent(query)}`, {
      headers: { Accept: "application/json" }
    })

    if (!response.ok) {
      this.setStatus("Endereço não encontrado. Tente outro termo de busca.")
      return
    }

    const { lat, lng } = await response.json()
    this.goTo(lat, lng)
  }

  locate() {
    if (!navigator.geolocation) {
      this.setStatus("Seu navegador não suporta geolocalização.")
      return
    }
    this.setStatus("Obtendo sua localização...")
    navigator.geolocation.getCurrentPosition(
      ({ coords }) => {
        this.setStatus("")
        this.goTo(coords.latitude, coords.longitude)
      },
      () => this.setStatus("Não foi possível obter sua localização. Verifique a permissão do navegador.")
    )
  }

  goTo(lat, lng) {
    this.origin = [lat, lng]
    this.map.setView([lat, lng], 12)
  }

  setStatus(message) {
    this.statusTarget.textContent = message
    this.statusTarget.classList.toggle("hidden", !message)
  }

  escape(value) {
    const div = document.createElement("div")
    div.textContent = value ?? ""
    return div.innerHTML
  }
}
