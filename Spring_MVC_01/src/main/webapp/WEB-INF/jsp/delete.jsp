<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Delete User Form</title>

<!-- Bootstrap 4 CSS -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">

<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f2f2f2;
        padding: 40px;
    }
    form {
        background-color: white;
        padding: 30px;
        border-radius: 10px;
        box-shadow: 0 0 10px rgba(0,0,0,0.1);
        width: 400px;
        margin: auto;
    }
    input[type="text"] {
        width: 100%;
        padding: 10px;
        margin-bottom: 20px;
        border: 1px solid #ccc;
        border-radius: 5px;
    }
    input[type="submit"] {
        background-color: #ff4d4d;
        color: white;
        padding: 10px 20px;
        border: none;
        border-radius: 5px;
        cursor: pointer;
        width: 100%;
        font-weight: bold;
    }
    input[type="submit"]:hover {
        background-color: #e60000;
    }
</style>
</head>
<body>

     <%@ include file="header.jsp" %> 
<!-- Delete Form -->
<form action="deleteUsery" id="form">
    <input type="text" placeholder="Enter Your ID" name="id" value="${data.id}" /><br>
    <input type="text" placeholder="Enter Your Name" name="name" value="${data.name}" /><br>
    <input type="text" placeholder="Enter Your Salary" name="salary" value="${data.salary}" /><br>
    <input type="submit" value="Delete User" />
</form>

<div class="modal fade" id="confirmModal" tabindex="-1" role="dialog" aria-labelledby="confirmModalLabel" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered" role="document">
    <div class="modal-content">
      <div class="modal-header bg-danger text-white">
        <h5 class="modal-title" id="confirmModalLabel">Confirm Deletion</h5>
        <button type="button" class="close text-white" data-dismiss="modal" aria-label="Close">
          <span aria-hidden="true">&times;</span>
        </button>
      </div>
      <div class="modal-body">
        Are you sure you want to delete this record? This action cannot be undone.
      </div>
      <div class="modal-footer">
        <button type="button" id="cancelBtn" class="btn btn-secondary" data-dismiss="modal">Cancel</button>
        <button type="button" id="confirmBtn" class="btn btn-danger">Delete</button>
      </div>
    </div>
  </div>
</div>

<!-- jQuery + Bootstrap 4 JS -->
<script src="https://code.jquery.com/jquery-3.6.4.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"></script>

<script>
$(document).ready(function(){

    // Intercept form submit
    $("#form").on("submit", function(e){
        e.preventDefault(); // stop normal submit
        $("#confirmModal").modal("show"); // show modal
    });

    // On confirm button click
    $("#confirmBtn").click(function(){
        $("#form").attr("action", "deleteUsere").off("submit").submit();
    });

    // On cancel button click
    $("#cancelBtn").click(function(){
        $("#form").attr("action", "selectAll").off("submit").submit();
    });

});
</script>

</body>
</html>
