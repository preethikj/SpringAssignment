<%@ page contentType="text/html;charset=UTF-8" %>

<html>
<head>
    <title>Update Employee</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
</head>

<body class="flex items-center justify-center min-h-screen bg-gradient-to-br from-gray-900 via-gray-800 to-black p-4 md:p-10">

<div class="bg-white shadow-xl rounded-2xl p-8 w-full max-w-md">

    <h2 class="text-3xl font-bold text-center text-orange-500 mb-6">
        Update Employee
    </h2>

    <form action="/employees/update/${employee.id}"
          method="post"
          class="space-y-4">

        <div>
            <label class="block mb-1 font-medium">Employee ID</label>
            <input type="number"
                   name="id"
                   value="${employee.id}"
                   readonly
                   class="w-full bg-gray-100 border border-gray-300 rounded-lg p-3"/>
        </div>
        <div>
            <label class="block mb-1 font-medium">Name</label>
            <input type="text"
                   name="name"
                   value="${employee.name}"
                   class="w-full border border-gray-300 rounded-lg p-3 focus:outline-none focus:ring-2 focus:ring-orange-400"/>
        </div>
        <div>
            <label class="block mb-1 font-medium">Email</label>
            <input type="text"
                   name="email"
                   value="${employee.email}"
                   class="w-full border border-gray-300 rounded-lg p-3 focus:outline-none focus:ring-2 focus:ring-orange-400"/>
        </div>
        <div>
            <label class="block mb-1 font-medium">Location</label>
            <input type="text"
                   name="location"
                   value="${employee.location}"
                   class="w-full border border-gray-300 rounded-lg p-3 focus:outline-none focus:ring-2 focus:ring-orange-400"/>
        </div>
        <button type="submit"
                class="w-full bg-orange-500 hover:bg-orange-600 text-white font-semibold py-3 rounded-lg transition duration-300">
            Update Employee
        </button>
    </form>

    <div class="text-center mt-6">
        <a href="/employees/displayAll" class="text-blue-500 hover:underline font-medium">
         Back to Employees
        </a>
    </div>
</div>
</body>
</html>