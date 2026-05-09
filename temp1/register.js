function toggleFields() {
    const type = document.getElementById("r_type").value;
    const hospitalFields = document.getElementById("hospitalFields");
    const pharmacyFields = document.getElementById("pharmacyFields");

    // මුලින්ම දෙකම සඟවන්න (අලුත් UI එකේ අපි පාවිච්චි කරන්නේ 'hidden' class එක)
    hospitalFields.classList.add("hidden");
    pharmacyFields.classList.add("hidden");

    // තෝරාගත් වර්ගය අනුව අදාළ කොටස පෙන්වන්න
    if (type === "Hospital") {
        hospitalFields.classList.remove("hidden");
    } else if (type === "Pharmacy") {
        pharmacyFields.classList.remove("hidden");
    }
}

document.getElementById("registerForm").onsubmit = function(e) {
    e.preventDefault();
    
    // දත්ත එකතු කරගන්නා ආකාරය නිවැරදියි
    const data = {
        action: "register_client",
        username: document.getElementById("r_username").value,
        password: document.getElementById("r_password").value,
        email: document.getElementById("r_email").value,
        phone_no: document.getElementById("r_phone").value,
        building_no: document.getElementById("r_bno").value,
        street: document.getElementById("r_street").value,
        city: document.getElementById("r_city").value,
        client_type: document.getElementById("r_type").value,
        
        // Hospital Fields
        hospital_name: document.getElementById("r_hname").value,
        branch: document.getElementById("r_branch").value,
        director_name: document.getElementById("r_director").value,
        ward_count: document.getElementById("r_wards").value,
        
        // Pharmacy Fields
        pharmacy_name: document.getElementById("r_pname").value,
        pharmacist_reg_no: document.getElementById("r_regno").value
    };

    // Fetch API එක හරහා PHP එකට දත්ත යැවීම
    fetch("index.php", {
        method: "POST",
        headers: {
            "Content-Type": "application/json" // මේ Header එක එකතු කිරීම වඩාත් සුදුසුයි
        },
        body: JSON.stringify(data)
    })
    .then(res => res.json())
    .then(res => {
        alert(res.message);
        if(res.success) window.location.href = "login.html";
    })
    .catch(err => console.error("Error:", err));
};