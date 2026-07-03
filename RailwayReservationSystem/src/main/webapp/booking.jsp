<!DOCTYPE html>
<html>
<head>
    <title>Book Ticket - Railway Reservation</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px;
        }
        
        .container {
            max-width: 550px;
            margin: 0 auto;
            background: white;
            border-radius: 15px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            overflow: hidden;
        }
        
        .header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 30px;
            text-align: center;
        }
        
        .header h1 {
            font-size: 28px;
            margin-bottom: 5px;
        }
        
        .header p {
            opacity: 0.9;
            font-size: 14px;
        }
        
        .form-container {
            padding: 30px;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        .form-group label {
            display: block;
            font-weight: 600;
            color: #333;
            margin-bottom: 8px;
            font-size: 14px;
        }
        
        .form-group label span {
            color: red;
        }
        
        .form-group input, .form-group select {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 14px;
            transition: all 0.3s ease;
            font-family: inherit;
        }
        
        .form-group input:focus, .form-group select:focus {
            outline: none;
            border-color: #764ba2;
            box-shadow: 0 0 0 3px rgba(118, 75, 162, 0.1);
        }
        
        .form-group input:hover, .form-group select:hover {
            border-color: #667eea;
        }
        
        .passenger-details {
            background: #f8f9fa;
            padding: 15px;
            border-radius: 8px;
            margin-top: 10px;
        }
        
        .passenger-row {
            display: flex;
            gap: 10px;
            margin-bottom: 10px;
            align-items: center;
        }
        
        .passenger-row input {
            flex: 1;
            margin: 0;
        }
        
        .btn-book {
            width: 100%;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 14px;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: transform 0.2s ease;
            margin-top: 10px;
        }
        
        .btn-book:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(118, 75, 162, 0.3);
        }
        
        .btn-book:active {
            transform: translateY(0);
        }
        
        .train-info {
            background: #e8f5e9;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 20px;
            border-left: 4px solid #4CAF50;
        }
        
        .train-info h3 {
            color: #2e7d32;
            margin-bottom: 10px;
            font-size: 16px;
        }
        
        .train-info p {
            color: #555;
            font-size: 14px;
            margin: 5px 0;
        }
        
        .nav-links {
            text-align: center;
            margin-top: 20px;
            padding-top: 20px;
            border-top: 1px solid #e0e0e0;
        }
        
        .nav-links a {
            color: #764ba2;
            text-decoration: none;
            margin: 0 10px;
            font-size: 14px;
        }
        
        .nav-links a:hover {
            text-decoration: underline;
        }
        
        .alert {
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 20px;
            display: none;
        }
        
        .alert-error {
            background: #ffebee;
            color: #c62828;
            border-left: 4px solid #c62828;
        }
        
        .alert-success {
            background: #e8f5e9;
            color: #2e7d32;
            border-left: 4px solid #2e7d32;
        }
        
        input[type=number] {
            -moz-appearance: textfield;
        }
        
        input[type=number]::-webkit-inner-spin-button,
        input[type=number]::-webkit-outer-spin-button {
            -webkit-appearance: none;
            margin: 0;
        }
        
        @media (max-width: 480px) {
            .form-container {
                padding: 20px;
            }
            
            .header h1 {
                font-size: 24px;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>Book Train Ticket</h1>
            <p>Fill the details to confirm your booking</p>
        </div>
        
        <div class="form-container">
            <!-- Alert messages -->
            <div id="errorAlert" class="alert alert-error"></div>
            <div id="successAlert" class="alert alert-success"></div>
            
            <form id="bookingForm" action="BookTicketServlet" method="post" onsubmit="return validateForm()">
                <div class="form-group">
                    <label>User ID <span>*</span></label>
                    <input type="number" name="userId" id="userId" placeholder="Enter your User ID" required>
                    <small style="color: #666; font-size: 12px;">Your user ID from registration</small>
                </div>
                
                <div class="form-group">
                    <label>Train ID <span>*</span></label>
                    <input type="number" name="trainId" id="trainId" placeholder="Enter Train ID" required>
                    <small style="color: #666; font-size: 12px;">Train ID from search results</small>
                </div>
                
                <div class="form-group">
                    <label>Journey Date <span>*</span></label>
                    <input type="date" name="journeyDate" id="journeyDate" required>
                    <small style="color: #666; font-size: 12px;">Select your travel date</small>
                </div>
                
                <div class="form-group">
                    <label>Number of Passengers <span>*</span></label>
                    <input type="number" name="passengers" id="passengers" min="1" max="10" value="1" required>
                    <small style="color: #666; font-size: 12px;">Maximum 10 passengers per booking</small>
                </div>
                
                <!-- Dynamic passenger details section -->
                <div id="passengerDetails" class="passenger-details" style="display: none;">
                    <h3 style="margin-bottom: 10px; font-size: 14px;">Passenger Details</h3>
                    <div id="passengerList"></div>
                </div>
                
                <div class="train-info" id="trainInfo" style="display: none;">
                    <h3>Selected Train Details</h3>
                    <div id="trainDetails"></div>
                </div>
                
                <button type="submit" class="btn-book">Confirm Booking</button>
            </form>
            
            <div class="nav-links">
                <a href="search.jsp">Search Trains</a> |
                <a href="cancel.jsp">Cancel Ticket</a> |
                <a href="index.jsp">Home</a> 
            </div>
        </div>
    </div>
    
    <script>
        // Auto-fill User ID from session (if available)
        window.onload = function() {
            // Set minimum date to today
            const today = new Date().toISOString().split('T')[0];
            document.getElementById('journeyDate').min = today;
            
            // Set max date to 90 days from now
            const maxDate = new Date();
            maxDate.setDate(maxDate.getDate() + 90);
            document.getElementById('journeyDate').max = maxDate.toISOString().split('T')[0];
            
            // Get train ID from URL parameter
            const urlParams = new URLSearchParams(window.location.search);
            const trainId = urlParams.get('trainId');
            if(trainId) {
                document.getElementById('trainId').value = trainId;
                fetchTrainDetails(trainId);
            }
        };
        
        // Fetch train details when Train ID is entered
        document.getElementById('trainId').addEventListener('change', function() {
            const trainId = this.value;
            if(trainId) {
                fetchTrainDetails(trainId);
            }
        });
        
        function fetchTrainDetails(trainId) {
            // You can implement an AJAX call to fetch train details
            // For now, showing static message
            const trainInfoDiv = document.getElementById('trainInfo');
            const trainDetailsDiv = document.getElementById('trainDetails');
            
            // This would be replaced with actual AJAX call to your servlet
            trainDetailsDiv.innerHTML = '<p>Loading train details...</p>';
            trainInfoDiv.style.display = 'block';
        }
        
        // Show passenger details when number changes
        document.getElementById('passengers').addEventListener('change', function() {
            const count = parseInt(this.value);
            const passengerDiv = document.getElementById('passengerDetails');
            const passengerList = document.getElementById('passengerList');
            
            if(count > 0 && count <= 10) {
                passengerDiv.style.display = 'block';
                passengerList.innerHTML = '';
                
                for(let i = 1; i <= count; i++) {
                    passengerList.innerHTML += `
                        <div class="passenger-row">
                            <input type="text" placeholder="Passenger ${i} Name" name="passengerName${i}" required>
                            <select name="passengerAge${i}" style="width: 100px;">
                                <option value="">Age</option>
                                ${generateAgeOptions()}
                            </select>
                            <select name="passengerGender${i}" style="width: 100px;">
                                <option value="">Gender</option>
                                <option value="Male">Male</option>
                                <option value="Female">Female</option>
                            </select>
                        </div>
                    `;
                }
            } else {
                passengerDiv.style.display = 'none';
            }
        });
        
        function generateAgeOptions() {
            let options = '';
            for(let i = 1; i <= 100; i++) {
                options += `<option value="${i}">${i}</option>`;
            }
            return options;
        }
        
        function validateForm() {
            const userId = document.getElementById('userId').value;
            const trainId = document.getElementById('trainId').value;
            const journeyDate = document.getElementById('journeyDate').value;
            const passengers = document.getElementById('passengers').value;
            
            if(!userId || !trainId || !journeyDate || !passengers) {
                showError('Please fill all required fields');
                return false;
            }
            
            if(userId < 1) {
                showError('Please enter a valid User ID');
                return false;
            }
            
            if(trainId < 1) {
                showError('Please enter a valid Train ID');
                return false;
            }
            
            const selectedDate = new Date(journeyDate);
            const today = new Date();
            today.setHours(0, 0, 0, 0);
            
            if(selectedDate < today) {
                showError('Journey date cannot be in the past');
                return false;
            }
            
            if(passengers < 1 || passengers > 10) {
                showError('Number of passengers must be between 1 and 10');
                return false;
            }
            
            return true;
        }
        
        function showError(message) {
            const alertDiv = document.getElementById('errorAlert');
            alertDiv.innerHTML = message;
            alertDiv.style.display = 'block';
            
            setTimeout(function() {
                alertDiv.style.display = 'none';
            }, 3000);
        }
        
        function showSuccess(message) {
            const alertDiv = document.getElementById('successAlert');
            alertDiv.innerHTML = message;
            alertDiv.style.display = 'block';
            
            setTimeout(function() {
                alertDiv.style.display = 'none';
            }, 3000);
        }
    </script>
</body>
</html>