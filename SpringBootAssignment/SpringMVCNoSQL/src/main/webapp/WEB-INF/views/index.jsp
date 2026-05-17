<%@ page contentType="text/html;charset=UTF-8" %>

<html>
<head>
    <title>Add Employee</title>
     <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <script src="https://cdn.tailwindcss.com"></script>
     <style>
            input[type=number]::-webkit-inner-spin-button,
            input[type=number]::-webkit-outer-spin-button {
                -webkit-appearance: none;
                margin: 0;
            }
      </style>
</head>
<body class="flex items-center justify-center min-h-screen bg-gradient-to-br from-gray-900 via-gray-800 to-black p-4 md:p-10">
<div class="bg-white shadow-xl rounded-2xl p-8 w-full max-w-md">
    <h2 class="text-3xl font-bold text-center text-blue-600 mb-6">
        Add Employee
    </h2>
    <form action="/employees" method="post" class="space-y-4">
        <div>
            <label class="block mb-1 font-medium">Employee ID</label>
            <input type="number"
                   name="id"
                   class="w-full border border-gray-300 rounded-lg p-3 focus:outline-none focus:ring-2 focus:ring-blue-400"/>
        </div>
        <div>
            <label class="block mb-1 font-medium">Name</label>
            <input type="text"
                   name="name"
                   class="w-full border border-gray-300 rounded-lg p-3 focus:outline-none focus:ring-2 focus:ring-blue-400"/>
        </div>
        <div>
            <label class="block mb-1 font-medium">Email</label>
            <input type="text"
                   name="email"
                   class="w-full border border-gray-300 rounded-lg p-3 focus:outline-none focus:ring-2 focus:ring-blue-400"/>
        </div>
        <div>
            <label class="block mb-1 font-medium">Location</label>
            <input type="text"
                   name="location"
                   class="w-full border border-gray-300 rounded-lg p-3 focus:outline-none focus:ring-2 focus:ring-blue-400"/>
        </div>
        <button type="submit"
                class="w-full bg-blue-500 hover:bg-blue-600 text-white font-semibold py-3 rounded-lg transition duration-300">
            Save Employee
        </button>
    </form>

    <div class="text-center mt-6">
        <a href="/employees/displayAll" class="text-blue-500 hover:underline font-medium">
            View Employees
        </a>
    </div>
</div>
</body>
</html>