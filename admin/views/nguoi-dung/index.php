<?php
session_start();

    require_once("../../../autoload/autoload.php");
    if(isset($_SESSION['id']) && isset($_SESSION['role_id']))
    {
      $id = $_SESSION['id'] ;
      $role_id= $_SESSION['role_id'];
    }
      
   checkLogin($id,$role_id);
    class viewAdmin extends My_Model
  {

  }
  $db = new viewAdmin();
  // lấy ra danh sạch các admin
  $data = $db->fetchAll('user');
?>
<!DOCTYPE html>
<html lang="en">
  <head>
  <?php require_once("../../teamplate/head.php"); ?>
 </head>

 <body class="nav-md">
    <div class="container body">
      <div class="main_container">
       <?php require_once("../../teamplate/sidebar.php"); ?>
        <!-- top navigation -->
        <?php require_once("../../teamplate/top.php"); ?>
        <!-- /top navigation -->

        <!-- page content -->
        
<div class="right_col" role="main">
  <div class="">
    <div class="page-title" id ="load">
        <div class="title_left">  <h3>Quản Lý Danh Sách Quản Trị</h3>  </div>
            <div class="title_right">
                <div class="col-md-5 col-sm-5 col-xs-12 form-group pull-right top_search">
                    <!-- <div class="input-group">
                        <input type="text" class="form-control" placeholder="Search for...">
                        <span class="input-group-btn">
                            <button class="btn btn-default" type="button">Go!</button>
                        </span>
                    </div> -->
                </div>
            </div>
            <div class="col-md-12 col-sm-12 col-xs-12 form-group pull-right ">
                <button type="button" class="btn btn-round btn-danger" onclick="history.go(-1); return false;" style="float: right;" >Trở lại</button>
            </div>
        </div>

        <div class="clearfix"></div>
            <div class="row">
                <div class="col-md-12 col-sm-12 col-xs-12">
                    <div class="x_panel">
                        <div class="x_title">
                            <h2>Danh sách người dùng <small>sub title</small></h2>
                            <ul class="nav navbar-right panel_toolbox">
                                <li><a class="collapse-link"><i class="fa fa-chevron-up"></i></a></li>
                                <li class="dropdown">
                                    <a href="#" class="dropdown-toggle" data-toggle="dropdown" role="button" aria-expanded="false"><i class="fa fa-wrench"></i></a>
                                    
                                </li>
                                <li><a class="close-link"><i class="fa fa-close"></i></a></li>
                            </ul>
                             <div class="clearfix"></div>
                        </div>
                        <div class="x_content">
                        <div class="row">
                        <div class="col-sm-12">
                            <form method="get" action="" class="list_filter form">
                                <table class="table table-bordered">
                                    <!-- hiển thị thông báo lỗi -->
                                    <?php 
                                      if(isset($_SESSION['success']))
                                      {
                                        success($_SESSION['success']);
                                        unset($_SESSION['success']);
                                      }
                                    ?>
                                    <!-- end -->
                                    <thead>
                                        <tr>
                                         
                                          <th>Mã số</th>
                                          <th>Name</th>
                                          <th>Email</th>
                                          <th>Phone</th>
                                          <th>Address</th>
                                          <th>Delete</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                    
                                    <?php $stt = 0 ?>
                                    <?php foreach($data as $value): ?>
                                    <tr class="row_<?php echo $value['id']?>">
                                      
                                      <td class="center"><?php echo $stt = $stt +1 ?></td>
                                      <td><?php echo $value['name'] ?></td>
                                      <td><?php echo $value['email'] ?> </td>
                                      <td><?php echo $value['phone'] ?> </td>
                                      <td><?php echo $value['address'] ?> </td>
                                      <td class="center">
                                        <a href ="../../controller/nguoi-dung.php?action=delete&id=<?php echo $value['id'] ?>" class="verify_action" > 
                                          <i class="fa fa-trash-o" id = "icon_red"  >
                                          </i>
                                        </p>
                                      </td>
                                    </tr>
                                 <?php endforeach;?>
                                    </tbody>
                                </table>
                            <div class="list_actions itemActions">
                               
                            </div>
                      </form>
                    </div>
                  </div>
                  </div>
                </div>
              </div>
            </div>
          </div>
     </div>

        <!-- /page content -->

        <!-- footer content -->
        <footer>
          <?php require_once("../../teamplate/footer.php"); ?>
           
        </footer>
        <!-- /footer content -->
      </div>
    </div>

    <?php require_once("../../teamplate/link_jquery.php"); ?>
  </body>
</html>