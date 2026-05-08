<?php
session_start();
    require_once("../../autoload/autoload.php");

    class Admin extends My_Model
    {
        public function __construct()
        {
            parent::__construct();
        }

  
        // chỉnh sửa quản trị viên
        public function actionEdit($data,$file){
            $id = $data['id'];
            // tạo mảng trổng lưu thông báo lỗi
            $error = array();
            // tạo mảng lưu các giá trị get từ form về 
            $admin = array();

            // kiểm tra giá trị name nhập vào
            if(testInputString($data['name']))
            {
                $admin['name'] = testInputString($data['name']);
            }
            else
            {
                $error[] ="name";
            }

            // kiểm tra giá trị email nhập vào 
            if(testInputString($data['email']))
            {
                $admin['email'] = testInputString($data['email']);
            }
            else
            {
                $error[] ="email";
            }


            if(testInputString($data['phone']))
            {
                $admin['phone'] = testInputString($data['phone']);
            }
            else
            {
                $error[] ="phone";
            }

            if(testInputString($data['address']))
            {
                $admin['address'] = testInputString($data['address']);
            }
            else
            {
                $error[] ="address";
            } 


            if(testInputString($data['roles_id']))
            {
                $admin['role_id'] = testInputString($data['roles_id']);
            }
            else
            {
                $error[] ="roles_id";
            } 
            if (!empty($file['image']['name'])) {
                 # code...
                $admin['avata'] =  uploadImage($file,'user','edit');
             }



            //pre($error);
           if (empty($error)) {
               # code...
                $user = parent::fetchwhere('user','id = '.$id);
                

                foreach($user as $value)
                {
                    $email = $value['email'];
                }
                if($email == $admin['email'])
                {
                    // nếu email trùng thì cho chỉnh sửa
                    $where = array('id'=>$id);
                    parent::update('user',$admin,$where);
                    $_SESSION['success'] = "Chỉnh sửa thành công .";
                    rdr_url("../views/admin/index.php");

                }else
                {
                    // ngược lại tìm kiếm xem nếu emal nhập vòa có trong csdl hay chưa
                    $where = "email = '".$admin['email']."' ";
                    $data = parent::fetchwhere('user',$where);
                    if(empty($data))
                    {
                        // chưa có thì tiến hành thêm
                        $where = array('id'=>$id);
                        parent::update('user',$admin,$where);
                        $_SESSION['success'] = "Chỉnh sửa thành công .";
                        rdr_url("../views/admin/index.php");

                    }
                    else
                    {
                        // nếu đã tồn tại thì show thông báo
                        $_SESSION['error'] = "Email quản trị đã tồn tại.";
                        rdr_url("../views/admin/index.php?action=add");
                    }

                }
            }else{
                //rdr_url("../views/admin/index.php?action=edit&id".$id);
            }
           
           
        }

        public function deletes($data)
        {
            if (isset($_GET['id'])) {
                # code...
                $id = $_GET['id'];
                settype ($id, "int");
                $this->_del($id);
            }else{
                $_SESSION['error'] = "Admin không tồn tại";
                rdr_url("../views/admin/index.php"); 
            }
            
        }
        // hàm xóa
        public function _del($id,$rediect = true)
        {

            $data = parent::fetchid('user',$id);
            if(!empty($data))
            {
                parent::delete('user',$id);
                $_SESSION['success'] = "Admin đã được xóa.";
                rdr_url("../views/admin/index.php"); 
                
            }
            else
            {
                $_SESSION['error'] = "Admin không tồn tại";
                
            }
        }


        // end class
    }





   $actionAdmin = new Admin();
    switch($_REQUEST['action']){
        case 'add':
            if($_SERVER['REQUEST_METHOD']=='POST')
                {
                    $actionAdmin ->actionAdd($_REQUEST,$_FILES);
                }
        break;
        case 'edit':
            if($_SERVER['REQUEST_METHOD']=='POST')
                {
                    $actionAdmin ->actionEdit($_REQUEST,$_FILES);
                }  
            break;
        case 'delete':
                if($_SERVER['REQUEST_METHOD']=='GET')
                {
                    $actionAdmin ->deletes($_REQUEST);
                } 
            break;
        case 'deleteall':
            # code...
                    $actionAdmin ->deleteall($_REQUEST);
            break;
        
        default:
           
            break;

    }


?>