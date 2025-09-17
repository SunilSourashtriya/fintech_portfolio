console.log "Contacts CoffeeScript loaded"

document.addEventListener "DOMContentLoaded", ->

  csrfToken = document.querySelector('meta[name="csrf-token"]')?.content || ''

  postData = (url, data, parseJson, callback) ->
    fetch(url,
      method: "POST"
      headers:
        "Content-Type": "application/json"
        "Accept": if parseJson then "application/json" else "text/plain"
        "X-CSRF-Token": csrfToken
      body: JSON.stringify(data)
    ).then (response) ->
      if parseJson then response.json() else response.text()
    .then callback
    .catch (err) -> alert "Error: #{err}"

  showFlash = (type, text) ->
    header = document.querySelector('.flash-header .container')
    container = header || document.querySelector('.container') || document.body
    flashEl = document.createElement('div')
    flashEl.className = if type is 'notice' then 'notice' else 'alert'
    flashEl.textContent = text
    if header?
      # Use normal flow in header area
      container.appendChild(flashEl)
    else
      # Fallback to fixed top-center if header not found
      flashEl.style.position = 'fixed'
      flashEl.style.top = '12px'
      flashEl.style.left = '50%'
      flashEl.style.transform = 'translateX(-50%)'
      flashEl.style.zIndex = '9999'
      flashEl.style.minWidth = '280px'
      flashEl.style.textAlign = 'center'
      flashEl.style.boxShadow = '0 10px 30px rgba(0,0,0,0.35)'
      container.appendChild(flashEl)
    setTimeout (->
      flashEl.remove()
    ), 2000

  handleButtonClick = (btn, action) ->
    btn.addEventListener "click", (e) ->
      contactId = btn.dataset.contactId
      templateSelect = document.querySelector("#template_#{contactId}")
      return unless templateSelect?

      templateId = templateSelect.value

      if action is "preview"
        postData("/contacts/preview",
          { contact_id: contactId, template_id: templateId }, false,
          (data) ->
            previewContainer = document.querySelector("#preview_#{contactId}")
            previewContainer.innerText = data if previewContainer?
        )
      else if action is "send"
        postData("/contacts/send_email.json",
          { contact_id: contactId, template_id: templateId }, true,
          (resp) ->
            if resp?.ok
              showFlash('notice', resp.message)
            else
              showFlash('alert', resp?.message || 'Failed to send email')
        )

  document.querySelectorAll(".preview-btn").forEach (btn) -> handleButtonClick(btn, "preview")
  document.querySelectorAll(".send-btn").forEach (btn) -> handleButtonClick(btn, "send")
