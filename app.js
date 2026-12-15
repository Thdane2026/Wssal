const toggle = document.getElementById("languageToggle");
let language = "ar";
toggle.addEventListener("click", () => {
  language = language === "ar" ? "en" : "ar";
  document.documentElement.lang = language;
  document.documentElement.dir = language === "ar" ? "rtl" : "ltr";
  document.querySelectorAll("[data-ar][data-en]").forEach((element) => {
    element.textContent = element.dataset[language];
  });
  toggle.textContent = language === "ar" ? "English" : "العربية";
});