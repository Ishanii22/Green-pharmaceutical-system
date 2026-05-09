function loadMedicines() {
    console.log("Loading medicines...");
    fetch("index.php?action=get_all_medicines")
    .then(res => res.json())
    .then(response => {
        const tbody = document.getElementById("medicineTableBody");
        if (response.success) {
            tbody.innerHTML = "";
            response.data.forEach(med => {
                tbody.innerHTML += `<tr>
                    <td>${med.medicine_id}</td>
                    <td>${med.brand_name} (${med.generic_name})</td>
                    <td>${med.dosage}</td>
                    <td>${med.unit_price}</td>
                    <td>${med.current_quantity}</td>
                    <td>${med.expiry_date}</td>
                    <td><button onclick="deleteMedicine(${med.medicine_id})">Delete</button></td>
                </tr>`;
            });
        }
    })
    .catch(err => console.error("Error loading medicines:", err));
}


function addMedicine(event) {
    event.preventDefault();
    const data = {
        action: "add_medicine",
        generic_name: document.getElementById("m_generic").value,
        brand_name: document.getElementById("m_brand").value,
        dosage: document.getElementById("m_dosage").value,
        unit_price: document.getElementById("m_price").value,
        expiry_date: document.getElementById("m_expiry").value,
        current_quantity: document.getElementById("m_qty").value
    };

    fetch("index.php", {
        method: "POST",
        body: JSON.stringify(data)
    })
    .then(res => res.json())
    .then(res => {
        alert(res.message);
        loadMedicines();
        event.target.reset();
    });
}

function deleteMedicine(id) {
    if(confirm("Are you sure?")) {
        fetch("index.php", {
            method: "POST",
            body: JSON.stringify({ action: "delete_medicine", medicine_id: id })
        })
        .then(() => loadMedicines());
    }
}

window.onload = loadMedicines;