<html>
<head>
    <title>Search Trains</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            padding: 20px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
        }
        .container {
            max-width: 600px;
            margin: 0 auto;
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
        }
        h2 {
            color: #333;
            text-align: center;
        }
        select, input[type=text] {
            width: 100%;
            padding: 10px;
            margin: 10px 0;
            border: 1px solid #ddd;
            border-radius: 5px;
            box-sizing: border-box;
        }
        input[type=submit] {
            width: 100%;
            background: #764ba2;
            color: white;
            padding: 10px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
        }
        input[type=submit]:hover {
            background: #5a3a7a;
        }
        .nav-links {
            text-align: center;
            margin-top: 20px;
        }
        .nav-links a {
            color: #764ba2;
            text-decoration: none;
            margin: 0 10px;
        }
        .info {
            margin-top: 20px;
            padding: 15px;
            background: #e8f5e9;
            border-radius: 5px;
            font-size: 14px;
            border-left: 4px solid #4CAF50;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Search Trains</h2>
        
        <form action="SearchTrainServlet" method="post">
            Source Station:
            <select name="source" required>
                <option value="">Select Source</option>
                <option value="Delhi">Delhi</option>
                <option value="Mumbai">Mumbai</option>
                <option value="Bangalore">Bangalore</option>
                <option value="Chennai">Chennai</option>
                <option value="Hyderabad">Hyderabad</option>
                <option value="Kolkata">Kolkata</option>
                <option value="Agra">Agra</option>
                <option value="Pune">Pune</option>
            </select>
            
            Destination Station:
            <select name="destination" required>
                <option value="">Select Destination</option>
                <option value="Delhi">Delhi</option>
                <option value="Mumbai">Mumbai</option>
                <option value="Bangalore">Bangalore</option>
                <option value="Chennai">Chennai</option>
                <option value="Hyderabad">Hyderabad</option>
                <option value="Kolkata">Kolkata</option>
                <option value="Agra">Agra</option>
                <option value="Pune">Pune</option>
            </select>
            
            <input type="submit" value="Search Trains">
        </form>
        
        <div class="info">
            <strong>Available Routes in Database:</strong><br>
            [1] Delhi to Mumbai (Rajdhani Express)<br>
            [2] Bangalore to Chennai (Shatabdi Express)<br>
            [3] Hyderabad to Delhi (Duronto Express)<br>
        </div>
        
        <div class="nav-links">
            <a href="booking.jsp">Book Ticket</a> |
            <a href="cancel.jsp">Cancel Ticket</a> |
            <a href="index.jsp">Home</a> 
        
        </div>
    </div>
</body>
</html>