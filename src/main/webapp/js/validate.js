function addRule(id, isValid, message) {
    const input = document.getElementById(id);
    if (!input) {
        return;
    }
    function check() {
        const value = input.value;
        const ok = value === "" || isValid(value);
        input.setCustomValidity(ok ? "" : message);
    }
    input.addEventListener("input", check);
    check();
}

const notBlank = function (v) { return v.trim() !== ""; };

addRule("name", notBlank, "Please enter your name.");
addRule("phone", function (v) { return /^\d{10}$/.test(v.trim()); },
    "Enter a 10-digit phone number, or leave it empty.");
if (document.getElementById("name")) {
    addRule("password", function (v) { return v.length >= 6; },
        "Use at least 6 characters.");
}

addRule("line1", notBlank, "Please enter your address.");
addRule("city", notBlank, "Please enter your city.");
addRule("pincode", function (v) { return /^\d{6}$/.test(v.trim()); },
    "Pincode must be exactly 6 digits.");
