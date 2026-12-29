const search = document.querySelector('#search')
const dialog = document.querySelector('dialog')
const input = dialog.querySelector('input')
const results = dialog.querySelector('nav')
const indexURL = document.currentScript.dataset.index
let pages

function showResults() {
  const query = input.value.trim().toLowerCase()
  results.replaceChildren()
  for (const page of pages) {
    const start = page.text.toLowerCase().indexOf(query)
    if (start < 0 && !page.title.toLowerCase().includes(query)) continue
    const link = document.createElement('a')
    link.href = page.url
    link.textContent = page.title
    if (query && start >= 0) {
      const snippet = document.createElement('small')
      const before = page.text.lastIndexOf(' ', Math.max(0, start - 35))
      const after = page.text.indexOf(' ', start + query.length + 65)
      snippet.textContent = (before < 0 ? '' : '…') +
        page.text.slice(before + 1, after < 0 ? undefined : after) + (after < 0 ? '' : '…')
      link.append(snippet)
    }
    results.append(link)
  }
  if (!results.childElementCount) results.textContent = 'No matching guides.'
}

input.onkeydown = event => {
  if (event.key === 'Enter') {
    event.preventDefault()
    results.querySelector('a')?.click()
  }
}

search.hidden = false
search.onclick = async () => {
  dialog.showModal()
  input.select()
  if (pages) return
  results.textContent = 'Loading guides…'
  try {
    const response = await fetch(indexURL)
    if (!response.ok) throw new Error(response.statusText)
    pages = await response.json()
    input.oninput = showResults
    showResults()
  } catch {
    results.textContent = 'Search is unavailable. Close and reopen to try again.'
  }
}
document.addEventListener('keydown', event => {
  if (event.key === '/' && !dialog.open && !event.metaKey && !event.ctrlKey && !event.altKey) {
    event.preventDefault()
    search.click()
  }
})
