<?php
  require_once("../../../autoload/autoload.php");

    if(isset($_SESSION['id']) && isset($_SESSION['role_id']))
        {
          $id = $_SESSION['id'] ;
          $role_id= $_SESSION['role_id'];
        }
      
        checkLogin($id,$role_id);

  /**
  * 
  */
  class showData
  {
    public $db;
    public  function __construct()
    {
      # code...
      $this->db = new My_Model();
    }
    // lấy ra danh sách danh mục
    public function show_list($start, $display, $parentId)
    {
      $data = $this->db ->fetchCategory('category' , $start, $display, $parentId);
      return $data;
    }
    // đếm số danh mục 
     public function countid()
     {
       $data = $this->db->countTable('category');
       return $data;
     }

     // hiển thị danh mục cha
     public function show_parent($table,$where)
     {
        $data = $this->db->fetchwhere($table,$where);
        return $data;
     }
     public function getCategory()
    {
      $data = $this->db->fetchwhere('category', 'parent_id = 0');
      return $data;
    }

  }
  // khởi tạo đối tượng
  $show_list_cate = new showData();

  $display = 10;
  $start = (isset($_GET['s']) && filter_var($_GET['s'],FILTER_VALIDATE_INT,array('min_range'=>1)))?$_GET['s']:0;
  $parentId = isset($_GET['parent_id']) ? $_GET['parent_id'] : '';
  $record = $show_list_cate ->countid();
  $data =$show_list_cate ->show_list($start, $display, $parentId);
  $categories = $show_list_cate->getCategory();
  
?>
<div class="right_col" role="main">
  <div class="">
    <div class="page-title">
        <div class="title_left">  <h3>Danh Mục</h3>  </div>
            <div class="row">
                <div class="col-md-9 col-sm-9 col-xs-9">
                    <form method="get">
                        <div class="row">
                            <div class="col-md-3">
                                <select name="parent_id" id="" class="form-control">
                                    <option value="">Chọn danh mục</option>
                                    <?php foreach ($categories as $key => $category) : ?>
                                        <option value="<?= $category['id'] ?>"><?= $category['name'] ?></option>
                                    <?php endforeach; ?>
                                </select>
                            </div>
                            <div class="col-md-3">
                                <button type="submit" class="btn btn-round btn-primary" >Tìm kiếm </button>
                            </div>
                        </div>
                    </form>
                </div>
                <div class="col-md-3 col-sm-3 col-xs-3 form-group pull-right ">
                  <button type="button" class="btn btn-round btn-danger" onclick="history.go(-1); return false;" style="float: right;" >Trở lại</button>
                  <a href="index.php?action=add" class="btn btn-round btn-primary" style="float: right;">Thêm mới</a>
                </div>
            </div>

        </div>

        <div class="clearfix"></div>
            <div class="row">
                <div class="col-md-12 col-sm-12 col-xs-12">
                    <div class="x_panel">
                        <div class="x_title">
                            <h2>Danh sách danh mục<small>Danh sách</small></h2>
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
                                    <?php 
                                      if(isset($_SESSION['success']))
                                      {
                                        success($_SESSION['success']);
                                        unset($_SESSION['success']);
                                      }
                                      if(isset($_SESSION['error']))
                                      {
                                        warning($_SESSION['error']);
                                        unset($_SESSION['error']);
                                      }
                                    ?>
                                    <thead>
                                        <tr>
                                          <th>Mã số</th>
                                          <th>Thứ tự hiển thị</th>
                                          <th>Name</th>
                                          
                                          <th> Id danh mục cha</th>
                                         
                                          <th>Status</th>
                                          <th>Edit</th>
                                          <th>Delete</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                            
                                    <?php
                                      $stt = 0;
                                      if (empty($data)) {
                                        # code...
                                        $_SESSION['success'] = "Không có dữ liệu !!!";
                                      }else
                                      {
                                      foreach ($data as $key => $value) {
                                        # code...
                                        $stt = $stt +1 ;
                                echo'
                                <tr class="row_'.$value['id'].'">
                              <td class="center">'.$stt.'</td>
                              <td class="center" >'.$value['sort_order'].'</td>
                              <td>'.$value['name'].'</td>
                              
                              <td>';
                                $where = 'id = '.$value["parent_id"];
                                $parent_name = $show_list_cate-> show_parent('category',$where);
                              if(!empty($parent_name))
                              {
                                  foreach ($parent_name as $key => $values) {
                                    # code...
                                    echo $values['name'];
                                  }
                              }
                              else
                              {
                                echo "Danh mục cha";
                              }

                              echo '</td>
                              
                               <td class="center">';
                               if ($value['status'] ==1) {
                                 # code...
                                echo '<i class="fa fa-fw fa-check" style="font-size: 20px; color: #4caf50;"></i>';
                               }
                               else{
                                  echo '<i class="fa fa-fw fa-close" style="font-size: 20px; color: red;"></i>';
                               }

                              echo  '</td>
                              <td class="center">
                                <a href="index.php?action=edit&id='.$value['id'].'">
                                  <i class="fa fa-edit" style="font-size: 20px; color: #4caf50;">
                                  </i>
                                </a>
                              </td>
                              <td class="center">
                                <a href ="../../controller/danh-muc.php?action=delete&id='.$value['id'].'"  class="verify_action"> 
                                  <i class="fa fa-trash-o" style="font-size: 20px; color: red;">
                                  </i>
                                </p>
                              </td>
                            </tr>
                                ';
                              }
                              }
                            ?>
                          </tbody>
                        </table>
                      </form>
                    </div>
                  </div>
                   <?php
                      if (count($data) >= 10) {
                        $table ='category';
                        $link = 'index.php';
                        echo pagination($display,$table,$link,$record);
                      }
                    ?>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>