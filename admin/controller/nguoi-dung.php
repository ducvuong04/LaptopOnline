<?php
session_start();
    require_once("../../autoload/autoload.php");

    class User extends My_Model
    {
        public function __construct()
        {
            parent::__construct();
        }
        // xóa user
        public function deletes($data)
        {
            if (isset($_GET['id'])) {
                # code...
                $id = $_GET['id'];
                settype ($id, "int");
                $this->_del($id);
            }else{
                $_SESSION['error'] = "Người dùng không tồn tại";
                rdr_url("../views/nguoi-dung/index.php"); 
            }
            
        }

        public function _del($id,$rediect = true)
        {

            $data = parent::fetchid('user',$id);
            if(!empty($data))
            {
                parent::delete('user',$id);
                $_SESSION['success'] = "Admin đã được xóa.";
                rdr_url("../views/nguoi-dung/index.php"); 
                
            }
            else
            {
                $_SESSION['error'] = "Người dùng không tồn tại";
                
            }
        }


        // end class
    }





   $actionAdmin = new User();
    switch($_REQUEST['action']){
        case 'delete':
            if($_SERVER['REQUEST_METHOD']=='GET')
            {
                $actionAdmin ->deletes($_REQUEST);
            } 
         break;
        default:
        break;

    }


?>