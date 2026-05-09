//set as Global variable
let current_client_id = null;

window.onload = function(){
    //get stored JSON array from localStorage
    const current_clientData = JSON.parse(localStorage.getItem("current_client"));

    // if not logged, return to login page
    if (!current_clientData) {
        window.location.href = "login.html";
        return;
    }

    // extract cuurent_clientData & store as variables
    current_client_id = current_clientData.client_id;

    client_getmedicines();

    
}

// get available medicines for client
function client_getmedicines() {
    fetch("index.php?action=client_get_medicine", { method: "GET" })
    .then(res => res.json())
    .then(data => {
        const listDiv = document.getElementById("medicineList");
        listDiv.innerHTML = "";
        
        if(!data || data.length === 0) {
            listDiv.innerHTML = "No available medicines found.";
            return;
        }

        let tableHTML = `<table border="1" style="width: 100%; border-collapse: collapse;">
            <thead style="background-color: #f2f2f2;">
                <tr>
                    <th>ID</th><th>Generic Name</th><th>Brand</th><th>Price</th><th>Expiry</th><th>Stock</th><th>Qty</th><th>Add</th>
                </tr>
            </thead><tbody>`;

        data.forEach(medicine => {
            tableHTML += `<tr>
                <td>${medicine.medicine_id}</td>
                <td>${medicine.generic_name}</td>
                <td>${medicine.brand_name}</td>
                <td>${medicine.unit_price}</td>
                <td>${medicine.expiry_date}</td>
                <td>${medicine.current_quantity}</td>
                <td><input type="number" min="1" max="${medicine.current_quantity}" value="1" id="inputQuantity_${medicine.medicine_id}"></td>
                <td><button onclick="addToBill(${medicine.medicine_id}, ${medicine.unit_price})">Add</button></td>
            </tr>`;
        });
        tableHTML += `</tbody></table>`;
        listDiv.innerHTML = tableHTML;
    });
}

let totalBillAmount = 0; // to store total amount

let orderItems = []; 

function addToBill(medicine_id, unit_price){
    const inputQty = document.getElementById("inputQuantity_"+medicine_id);//read required quatity that user entered
    const inputQuantity = parseInt(inputQty.value);// convert user input quantity to int

    if (inputQuantity > 0){
       orderItems.push({
            id: medicine_id,
            price: unit_price,
            qty: inputQuantity
        }); 

        const lineTotal = inputQuantity * unit_price;
        totalBillAmount += lineTotal;
        updateBillTable();
    }
    else {
        alert("Enter valid quantity!");
    }

}

function updateBillTable() {
    const billBody = document.getElementById("bill-body");
    const grandTotal = document.getElementById("grand-total");
    
    // remove previous items in billl (Refresh the bill)
    billBody.innerHTML = "";

    // preview orderitem array in html 
    orderItems.forEach((item, index) => {
        const row = `
            <tr>
                <td>${item.id}</td>
                <td>Rs. ${item.price.toFixed(2)}</td>
                <td>${item.qty}</td>
                <td>Rs. ${(item.price * item.qty).toFixed(2)}</td>
                <td><button onclick="removeItem(${index})" style="background-color: #ff9800; color: white; padding: 5px;">Remove</button></td>
            </tr>
        `;
        billBody.innerHTML += row;
    });

    // preview total amount of bill
    grandTotal.innerText = "Total: Rs. " + totalBillAmount.toFixed(2);
}

function removeItem(index) {
    // udate total according to remove item
    const itemPrice = orderItems[index].price * orderItems[index].qty;
    totalBillAmount -= itemPrice;

    // remove item from arrray
    orderItems.splice(index, 1);

    // update the table again
    updateBillTable();
    
    console.log("Item removed. New total: " + totalBillAmount);
    if (totalBillAmount < 0) totalBillAmount = 0;
}

function submitOrder() {
    if (orderItems.length === 0) {
        alert("Please add at least one item.");
        return;
    }

    const dataToSend = {
        action: "submit_order",//set action as submit order
        items: orderItems,
        client_id: current_client_id,// set order for current client
        total: totalBillAmount
    };

    fetch("index.php", { 
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(dataToSend)
    })
    .then(response => response.json())
    .then(data => {
        if(data.success) {
            alert("Order placed successfully!");
            clearBill(); // after submit order clear bill
        } else {
            alert("Order failed: " + data.message);
        }
    })
    .catch(err => console.error("Error:", err));
}

function clearBill() {
    orderItems = [];
    totalBillAmount = 0;
    updateBillTable();
}

