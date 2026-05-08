<?php
session_start();
	require_once("../../autoload/autoload.php");
	class Cate
	{
		// khai báo biến 
		public $db;

		public function __construct()
		{
			// khởi tạo đối tượng
			$this->db = new My_Model();
		}
		/*
		*hàm insert vào csdl bảng category
		*/
		public function actionAdd($data)
		{
			// khởi tạo mảng
			$error = array();
			$category = array();
			// kiểm tra giá trị name nhập vào
			if(testInputString($data['name']))
			{
				$category['name'] = testInputString($data['name']);
			}
			else
			{
				$error[] ="name";
			}
			
			// kiểm tra giá trị sort_order nhập vào
			if(testInputString($data['sort_order']))
			{
				$category['sort_order'] = testInputString($data['sort_order']);
			}
			else
			{
				$error[] ="sort_order";
			}
			// kiểm tra giá trị parent_id nhập vào
			
			$category['parent_id'] = $data['parent_id'];
			

			// kiểm tra giá trị status nhập vào
			
			$category['status'] = $data['status'];
			
			
			$category['created_at'] = get_date();
			if (empty($error)) {
				# code...
				// kiểm tra tên danh mục đã tồn tại
				$data_cate = $this->db->fetchwhere("category","name = '".$category['name']."' ");
				if (empty($data_cate)) 
				{
					# code...
					# thêm dữ liệ vào csdl
					$this->db->insert('category',$category);
					$_SESSION['success'] = "Insert thành công danh mục.";
					rdr_url("../views/danh-muc/index.php");

				}
				else
				{
					// thông báo lỗi và chuyên trang
					$_SESSION['error'] = "Danh mục đã tồn tại (*).";
					rdr_url("../views/danh-muc/index.php?action=add");
				}	
			}
			else
			{
				// thông báo lỗi và chuyên trang
				$_SESSION['error'] = "Bạn cần nhập đầy đủ các trường có dấu (*).";
				rdr_url("../views/danh-muc/index.php?action=add");
			}
		}

		// end fuction actionAdd

		public function actionEdit($data)
		{
			// khởi tạo mảng
			$error = array();
			$category = array();
			$id = $data['id'];
			// kiểm tra giá trị name nhập vào
			if(testInputString($data['name']))
			{
				$category['name'] = testInputString($data['name']);
			}
			else
			{
				$error[] ="name";
			}

			// kiểm tra giá trị sort_order nhập vào
			if(testInputString($data['sort_order']))
			{
				$category['sort_order'] = testInputString($data['sort_order']);
			}
			else
			{
				$error[] ="sort_order";
			}
			// kiểm tra giá trị parent_id nhập vào
			
			$category['parent_id'] = $data['parent_id'];
			

			// kiểm tra giá trị status nhập vào
			
			$category['status'] = $data['status'];
			
			
			$category['created_at'] = get_date();
			if (empty($error)) 
			{
				# code...
				# update dữ liệu
				$this->db->update('category',$category,array("id" => $id));
				$_SESSION['success'] = "Update thành công danh mục.";
				rdr_url("../views/danh-muc/index.php");	
			}
			else
			{
				// thông báo lỗi và chuyên trang
				$_SESSION['error'] = "Bạn cần nhập đầy đủ các trường có dấu (*).";
				rdr_url("../views/danh-muc/index.php?action=edit&{$id}");
			}
		}

		// xóa danh mục
		public function deletes($data)
		{
			if (isset($_GET['id'])) {
				# code...
				$id = $_GET['id'];
				settype ($id, "int");
				$where = 'category_id = '.$id;
				$data = $this->db->fetchwhere('product',$where);
				if (!empty($data)) {
					$_SESSION['error'] = "Tồn tại danh mục con không thể xóa . Bạn cần xóa danh mục con và sản phẩm thuộc danh mục trước";
					rdr_url("../views/danh-muc/index.php");
					die;
				}
				$this->_del($id);
			}else{
				$_SESSION['error'] = "Danh mục không tồn tại";
				rdr_url("../views/danh-muc/index.php");	
			}
			
		}

		// hàm xóa danh mục
		public function _del($id,$rediect = true)
		{
			// kiêm tra xem có danh mục cha hay không 
			$where = 'parent_id = '.$id;
			$data = $this->db->fetchwhere('category',$where);

			if(empty($data))
			{
				// xóa danh mục
				$this->db->delete('category',$id);
				$_SESSION['success'] = "Danh mục đã được xóa.";
				rdr_url("../views/danh-muc/index.php");	
				
			}
			else
			{
				// thông báo tồn tại danh mục con thì k được xóa
				$_SESSION['error'] = "Tồn tại danh mục con không thể xóa . Bạn cần xóa danh mục con và sản phẩm thuộc danh mục trước";
				rdr_url("../views/danh-muc/index.php");	
			}
		}


	}

	$actionCate = new Cate();
	switch($_REQUEST['action']){
		// trường hợp thêm
		case 'add':
      		if($_SERVER['REQUEST_METHOD']=='POST')
				{
					$actionCate ->actionAdd($_REQUEST);
				}
        break;
        // sửa
	    case 'edit':
	    	if($_SERVER['REQUEST_METHOD']=='POST')
				{
					$actionCate ->actionEdit($_REQUEST);
				}  
	        break;
	     // xóa
	    case 'delete':
	        	if($_SERVER['REQUEST_METHOD']=='GET')
				{
					$actionCate ->deletes($_REQUEST);
				} 
	        break;

	    default:
	       
	        break;

	}
		
 ?>