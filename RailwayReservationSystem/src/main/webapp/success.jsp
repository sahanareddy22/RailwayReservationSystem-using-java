<!DOCTYPE html>
<html>
<head>
    <title>Booking Confirmed - Railway Reservation</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px;
        }
        
        .container {
            max-width: 800px;
            margin: 0 auto;
            background: white;
            border-radius: 15px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            overflow: hidden;
        }
        
        .success-header {
            background: linear-gradient(135deg, #11998e 0%, #38ef7d 100%);
            color: white;
            padding: 40px 30px;
            text-align: center;
        }
        
        .success-icon {
            font-size: 70px;
            margin-bottom: 15px;
            display: inline-block;
            background: rgba(255,255,255,0.2);
            width: 100px;
            height: 100px;
            line-height: 100px;
            border-radius: 50%;
        }
        
        .success-header h1 {
            font-size: 28px;
            margin-bottom: 10px;
        }
        
        .success-header p {
            opacity: 0.95;
            font-size: 16px;
        }
        
        .content {
            padding: 30px;
        }
        
        .booking-details {
            background: #f8f9fa;
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 25px;
        }
        
        .booking-details h3 {
            color: #333;
            margin-bottom: 15px;
            padding-bottom: 10px;
            border-bottom: 2px solid #e0e0e0;
        }
        
        .detail-row {
            display: flex;
            justify-content: space-between;
            padding: 12px 0;
            border-bottom: 1px dashed #e0e0e0;
        }
        
        .detail-row:last-child {
            border-bottom: none;
        }
        
        .detail-label {
            font-weight: bold;
            color: #555;
        }
        
        .detail-value {
            color: #333;
            font-weight: 500;
        }
        
        .ticket-card {
            background: linear-gradient(135deg, #fff 0%, #f8f9fa 100%);
            border: 2px solid #11998e;
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 25px;
            position: relative;
            overflow: hidden;
        }
        
        .ticket-card:before {
            content: "";
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 5px;
            background: linear-gradient(90deg, #11998e, #38ef7d);
        }
        
        .ticket-header {
            text-align: center;
            margin-bottom: 20px;
        }
        
        .ticket-header h2 {
            color: #11998e;
            font-size: 20px;
        }
        
        .ticket-number {
            text-align: center;
            font-size: 24px;
            font-weight: bold;
            color: #333;
            letter-spacing: 2px;
            margin: 15px 0;
            padding: 10px;
            background: #f0f0f0;
            border-radius: 5px;
            font-family: monospace;
        }
        
        .journey-info {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin: 20px 0;
        }
        
        .station {
            text-align: center;
        }
        
        .station-name {
            font-size: 18px;
            font-weight: bold;
            color: #333;
        }
        
        .station-code {
            font-size: 12px;
            color: #666;
        }
        
        .train-icon {
            font-size: 30px;
            text-align: center;
            color: #11998e;
        }
        
        .passenger-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }
        
        .passenger-table th {
            background: #11998e;
            color: white;
            padding: 10px;
            text-align: left;
            font-size: 14px;
        }
        
        .passenger-table td {
            padding: 8px 10px;
            border-bottom: 1px solid #e0e0e0;
            font-size: 14px;
        }
        
        .passenger-table tr:hover {
            background: #f5f5f5;
        }
        
        .action-buttons {
            display: flex;
            gap: 15px;
            margin-top: 20px;
            flex-wrap: wrap;
        }
        
        .btn {
            flex: 1;
            padding: 12px 20px;
            border: none;
            border-radius: 8px;
            font-size: 14px;
            font-weight: bold;
            cursor: pointer;
            text-decoration: none;
            text-align: center;
            transition: all 0.3s ease;
            display: inline-block;
        }
        
        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        
        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.3);
        }
        
        .btn-secondary {
            background: #f0f0f0;
            color: #333;
            border: 1px solid #ddd;
        }
        
        .btn-secondary:hover {
            background: #e0e0e0;
        }
        
        .btn-success {
            background: linear-gradient(135deg, #11998e 0%, #38ef7d 100%);
            color: white;
        }
        
        .btn-success:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(17, 153, 142, 0.3);
        }
        
        .print-section {
            text-align: center;
            margin-top: 20px;
            padding-top: 20px;
            border-top: 1px solid #e0e0e0;
        }
        
        .print-btn {
            background: none;
            border: none;
            color: #764ba2;
            cursor: pointer;
            font-size: 14px;
            padding: 5px 10px;
        }
        
        .print-btn:hover {
            text-decoration: underline;
        }
        
        @media (max-width: 768px) {
            .content {
                padding: 20px;
            }
            
            .journey-info {
                flex-direction: column;
                gap: 15px;
            }
            
            .train-icon {
                transform: rotate(90deg);
            }
            
            .action-buttons {
                flex-direction: column;
            }
            
            .passenger-table {
                font-size: 12px;
            }
            
            .passenger-table th, .passenger-table td {
                padding: 5px;
            }
        }
        
        @media print {
            body {
                background: white;
                padding: 0;
            }
            .action-buttons, .print-section {
                display: none;
            }
            .container {
                box-shadow: none;
                margin: 0;
                padding: 0;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="success-header">
            <div class="success-icon">OK</div>
            <h1>Ticket Booked Successfully</h1>
            <p>Your journey is confirmed. Happy Travels</p>
        </div>
        
        <div class="content">
            <div class="ticket-card">
                <div class="ticket-header">
                    <h2>INDIAN RAILWAYS</h2>
                    <p>E-Ticket</p>
                </div>
                
                <div class="ticket-number">
                    PNR: ${pnrNumber != null ? pnrNumber : "RWL" + System.currentTimeMillis()}
                </div>
                
                <div class="journey-info">
                    <div class="station">
                        <div class="station-name">${source != null ? source : "Source Station"}</div>
                        <div class="station-code">SRC</div>
                        <div style="font-size: 12px; margin-top: 5px;">${journeyDate != null ? journeyDate : "Travel Date"}</div>
                    </div>
                    
                    <div class="train-icon">
                        TO
                    </div>
                    
                    <div class="station">
                        <div class="station-name">${destination != null ? destination : "Destination Station"}</div>
                        <div class="station-code">DST</div>
                        <div style="font-size: 12px; margin-top: 5px;">Arrival</div>
                    </div>
                </div>
                
                <div class="booking-details">
                    <div class="detail-row">
                        <span class="detail-label">Train Name:</span>
                        <span class="detail-value">${trainName != null ? trainName : "Train Name"}</span>
                    </div>
                    <div class="detail-row">
                        <span class="detail-label">Train Number:</span>
                        <span class="detail-value">${trainId != null ? trainId : "Train Number"}</span>
                    </div>
                    <div class="detail-row">
                        <span class="detail-label">Total Passengers:</span>
                        <span class="detail-value">${passengerCount != null ? passengerCount : "0"} Passenger(s)</span>
                    </div>
                    <div class="detail-row">
                        <span class="detail-label">Booking Date:</span>
                        <span class="detail-value"><%= new java.text.SimpleDateFormat("dd/MM/yyyy HH:mm:ss").format(new java.util.Date()) %></span>
                    </div>
                    <div class="detail-row">
                        <span class="detail-label">Booking Status:</span>
                        <span class="detail-value" style="color: #11998e;">CONFIRMED</span>
                    </div>
                </div>
                
                <!-- Passenger Details Section -->
                <div class="booking-details">
                    <h3>Passenger Details</h3>
                    <table class="passenger-table">
                        <thead>
                            <tr>
                                <th>No.</th>
                                <th>Name</th>
                                <th>Age</th>
                                <th>Gender</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                String[] passengerNames = (String[]) session.getAttribute("passengerNames");
                                String[] passengerAges = (String[]) session.getAttribute("passengerAges");
                                String[] passengerGenders = (String[]) session.getAttribute("passengerGenders");
                                
                                if(passengerNames != null && passengerNames.length > 0) {
                                    for(int i = 0; i < passengerNames.length; i++) {
                                        out.println("<tr>");
                                        out.println("<td>" + (i+1) + "</td>");
                                        out.println("<td>" + (passengerNames[i] != null ? passengerNames[i] : "Not Provided") + "</td>");
                                        out.println("<td>" + (passengerAges[i] != null ? passengerAges[i] : "-") + "</td>");
                                        out.println("<td>" + (passengerGenders[i] != null ? passengerGenders[i] : "-") + "</td>");
                                        out.println("</tr>");
                                    }
                                } else {
                                    out.println("<tr><td colspan='4' style='text-align: center;'>No passenger details available</td></tr>");
                                }
                            %>
                        </tbody>
                    </table>
                </div>
            </div>
            
            <div class="action-buttons">
                <a href="search.jsp" class="btn btn-primary">Search More Trains</a>
                <a href="cancel.jsp" class="btn btn-secondary">Cancel Ticket</a>
                <a href="index.jsp" class="btn btn-success">Back to Home</a>
            </div>
            
            <div class="print-section">
                <button onclick="window.print()" class="print-btn">Print / Download Ticket</button>
                <br>
                <small style="color: #666;">Please carry a valid ID proof during journey</small>
            </div>
        </div>
    </div>
    
    <script>
        window.onload = function() {
            const icon = document.querySelector('.success-icon');
            if(icon) {
                icon.style.transform = 'scale(1.1)';
                setTimeout(function() {
                    icon.style.transform = 'scale(1)';
                }, 300);
            }
        };
    </script>
</body>
</html>