window.onload = function() {
    
    const clientData = JSON.parse(localStorage.getItem("current_client"));

    if (clientData) {
        
        const orgName = clientData.organization_name || clientData.username;

        document.getElementById("welcomeText").innerText = "Welcome, " + orgName + "!";
        document.getElementById("prof-org-name").innerText = orgName;

        document.getElementById("prof-username").innerText = clientData.username;
        document.getElementById("prof-email").innerText = clientData.email;
        document.getElementById("prof-phone").innerText = clientData.phone_no;
        
        
        document.getElementById("prof-address").innerText = 
            clientData.building_no + ", " + clientData.street + ", " + clientData.city + ".";
            
        document.getElementById("prof-type").innerText = clientData.client_type;

    } else {
        
        window.location.href = "login.html";
    }
}


function goToEditProfile() {
    const clientData = JSON.parse(localStorage.getItem("current_client"));
    if (clientData.client_type === "Hospital") {
        window.location.href = "update_hospital.html";
    } else {
        window.location.href = "update_pharmacy.html";
    }
}


function logout() {
    localStorage.removeItem("current_client");
    window.location.href = "login.html";
}