document.addEventListener "DOMContentLoaded", ->
  csrfToken = document.querySelector('meta[name="csrf-token"]')?.content || ''

  previewForTemplate = (templateId, contactId) ->
    url = "/email_templates/#{templateId}/preview"
    if contactId? then url += "?contact_id=#{encodeURIComponent(contactId)}"
    fetch(url, headers: { 'Accept': 'text/plain', 'X-CSRF-Token': csrfToken })
      .then (r) -> r.text()
      .then (text) ->
        pre = document.getElementById('template_preview_content')
        pre?.textContent = text
        panel = document.getElementById('template_preview')
        panel?.scrollIntoView({ behavior: 'smooth', block: 'start' })
      .catch (err) -> console.error('Preview error', err)

  getFirstContactId = ->
    el = document.querySelector('[data-first-contact-id]')
    if el? then el.getAttribute('data-first-contact-id') else null

  handler = (e) ->
    target = e.target
    return unless target.matches('.view-template, .preview-template')
    e.preventDefault()
    templateId = target.dataset.templateId
    contactId = getFirstContactId()
    previewForTemplate(templateId, contactId)

  document.addEventListener 'click', handler

