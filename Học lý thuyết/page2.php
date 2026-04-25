<html>
    <head></head>
    <body>
        <?php
        if(isset($_GET["username"])){
            echo "Xin chào: " .$_GET["username"];
        }
        if(isset($_GET["pass"])){
            echo "<p>Pass " .$_GET["pass"];
        }
        if(isset($_GET["DOB"])){
            echo "<p>Ngày sinh: " .$_GET["DOB"];
        }
        if(isset($_GET["Quequan"])){
            echo "<p>Quê quán: " .$_GET["Quequan"];
        }
        ?>
    </body>
</html>