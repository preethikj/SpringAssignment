<%@ page contentType="text/html;charset=UTF-8" %>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core"
           prefix="c" %>
<html>
<head>
    <title>Employees</title>
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="min-h-screen bg-gradient-to-br from-gray-900 via-gray-800 to-black p-4 md:p-10">
<div class="max-w-6xl mx-auto bg-white shadow-xl rounded-2xl p-4 md:p-8">
    <div class="flex flex-col md:flex-row justify-between items-center gap-4 mb-6">
        <h2 class="text-2xl md:text-3xl font-bold text-blue-600">
            Employee List
        </h2>
        <a href="/"
           class="bg-blue-500 hover:bg-blue-600 text-white px-5 py-3 rounded-lg transition duration-300">
            Add Employee
        </a>
    </div>
    <div class="overflow-x-auto">
        <table class="w-full border-collapse overflow-hidden rounded-xl">
            <thead>
            <tr class="bg-blue-500 text-white">
                <th class="p-4 text-left whitespace-nowrap">
                    ID
                </th>
                <th class="p-4 text-left whitespace-nowrap">
                    Name
                </th>
                <th class="p-4 text-left whitespace-nowrap">
                    Email
                </th>
                <th class="p-4 text-left whitespace-nowrap">
                    Location
                </th>
                <th class="p-4 text-center whitespace-nowrap">
                    Actions
                </th>
            </tr>
            </thead>
            <tbody>

            <c:forEach items="${employees}" var="emp">
                <tr class="border-b hover:bg-gray-100 transition duration-200">
                    <td class="p-4 whitespace-nowrap">
                        ${emp.id}
                    </td>
                    <td class="p-4 whitespace-nowrap">
                        ${emp.name}
                    </td>
                    <td class="p-4 whitespace-nowrap">
                        ${emp.email}
                    </td>
                    <td class="p-4 whitespace-nowrap">
                        ${emp.location}
                    </td>
                    <td class="p-4">
                        <div class="flex flex-col md:flex-row gap-2 justify-center">
                            <a href="/employees/${emp.id}"
                               class="bg-yellow-400 hover:bg-yellow-500 text-white text-center px-4 py-2 rounded-lg transition duration-300">
                                Edit
                            </a>
                            <a href="/employees/delete/${emp.id}"
                               class="bg-red-500 hover:bg-red-600 text-white text-center px-4 py-2 rounded-lg transition duration-300">
                                Delete
                            </a>
                        </div>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>