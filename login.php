<?php
$conn = mysqli_connect("localhost","root","","GON");
if(!$conn){
    die("No Connection");
}

$email = $_POST['email'];
$password = $_POST['password'];

$mysql = "SELECT * FROM memberstable WHERE email='$email' AND password='$password'";
$result = mysqli_query($conn,$mysql);

if(mysqli_num_rows($result)>0){
    echo"SUCCESS";
    exit();
}
else{
    echo"FAILED :( ";
}

mysqli_close($conn);




?>