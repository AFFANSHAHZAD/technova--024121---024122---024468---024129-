const form = document.getElementById("contact-form");
const feedback = document.getElementById("form-feedback");
const themeToggle = document.getElementById("theme-toggle");
const yearEl = document.getElementById("year");
const clockEl = document.getElementById("live-clock");

if (yearEl) {
  yearEl.textContent = new Date().getFullYear();
}

function updateClock() {
  if (clockEl) {
    clockEl.textContent = new Date().toLocaleTimeString();
  }
}
updateClock();
setInterval(updateClock, 1000);

if (themeToggle) {
  themeToggle.addEventListener("click", () => {
    document.body.classList.toggle("dark");
    themeToggle.textContent = document.body.classList.contains("dark")
      ? "Light Mode"
      : "Dark Mode";
  });
}

if (form && feedback) {
  form.addEventListener("submit", (event) => {
    event.preventDefault();

    const name = document.getElementById("name").value.trim();
    const email = document.getElementById("email").value.trim();
    const message = document.getElementById("message").value.trim();

    feedback.classList.remove("error", "success");

    if (!name) {
      feedback.textContent = "Please enter your name.";
      feedback.classList.add("error");
      return;
    }

    if (!email.includes("@") || !email.includes(".")) {
      feedback.textContent = "Please enter a valid email address.";
      feedback.classList.add("error");
      return;
    }

    if (message.length < 10) {
      feedback.textContent = "Message must be at least 10 characters.";
      feedback.classList.add("error");
      return;
    }

    feedback.textContent = "Message sent successfully.";
    feedback.classList.add("success");
    form.reset();
  });
}