const loginTab = document.getElementById("loginTab");
const signupTab = document.getElementById("signupTab");
const nameInput = document.getElementById("name");
const nameLabel = document.getElementById("nameLabel");
const heading = document.getElementById("heading");
const intro = document.getElementById("intro");
const submitButton = document.getElementById("submitButton");
const password = document.getElementById("password");
const feedback = document.getElementById("feedback");
let mode = "login";

function setMode(nextMode) {
  mode = nextMode;
  const signup = mode === "signup";
  loginTab.classList.toggle("active", !signup);
  signupTab.classList.toggle("active", signup);
  nameInput.hidden = !signup;
  nameLabel.hidden = !signup;
  nameInput.required = signup;
  password.autocomplete = signup ? "new-password" : "current-password";
  heading.textContent = signup ? "أنشئ حسابك في وصّال" : "مرحباً بعودتك";
  intro.textContent = signup ? "ابدأ رحلتك مع مجتمع وصّال." : "سجّل الدخول للمتابعة إلى وصّال.";
  submitButton.textContent = signup ? "إنشاء حساب" : "دخول";
  feedback.textContent = "هذه واجهة تجريبية؛ لم يتم ربط تسجيل الحسابات بخادم آمن بعد.";
}

loginTab.addEventListener("click", () => setMode("login"));
signupTab.addEventListener("click", () => setMode("signup"));
document.getElementById("authForm").addEventListener("submit", (event) => {
  event.preventDefault();
  feedback.textContent = "لم يتم إرسال بياناتك أو حفظها. ربط خدمة المصادقة الآمنة هو الخطوة التقنية التالية.";
});