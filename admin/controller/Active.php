<?php
session_start();
require_once("../../autoload/autoload.php");
class Active extends My_Model
{
    public function __construct()
    {
        parent::__construct();
    }

    public function actionPay($data)
    {

        $ids = validate_id($data['id']);

        $data = parent::fetchwhere('ordere', 'transaction_id = ' . $ids);

        foreach ($data as $val) {
            $id = $val['product_id'];

            $product = parent::fetchwhere('product', 'id =' . $id);

            foreach ($product as $value) {
                $qty = $value['qty'] - $val['qty'];
                $buyed = $value['buyed'] + $val['qty'];
            }


            $data = array('qty' => $qty, 'buyed' => $buyed);
            $where = array('id' => $id);
            if (parent::update('product', $data, $where)) {
            }
        }

        $datas = array('active' => 1);
        $where = array('id' => $ids);
        if (parent::update('transaction', $datas, $where)) {
        } else {
        }

        redirect_to('admin/views/home/');
    }

    public function actionUnpaid($data)
    {

        $ids = validate_id($data['id']);

        $data = parent::fetchwhere('ordere', 'transaction_id = ' . $ids);
        foreach ($data as $val) {
            $id = $val['product_id'];

            $product = parent::fetchwhere('product', 'id =' . $id);

            foreach ($product as $value) {
                $qty = $value['qty'] + $val['qty'];
                $buyed = $value['buyed'] - $val['qty'];
            }


            $data = array('qty' => $qty, 'buyed' => $buyed);
            $where = array('id' => $id);
            if (parent::update('product', $data, $where)) {
            }
        }
        $datas = array('active' => 0);
        $where = array('id' => $ids);
        parent::update('transaction', $datas, $where);
        redirect_to('admin/views/home/');
    }



    public function deleteTransaction($data)
    {
        if (isset($_GET['id'])) {
            # code...
            $id = $_GET['id'];
            settype($id, "int");
            $dataOrdere = parent::fetchwhere('ordere', 'transaction_id =' . $id);
            if (!empty($dataOrdere)) {

                $_SESSION['error'] = "Bạn cần xóa đơn hàng trước khi xóa giao dịch";
                redirect_to('admin/views/home/');
                die;
            }
            $this->_del($id);
        } else {
            $_SESSION['error'] = "Giao dịch không không tồn tại";
            redirect_to('admin/views/home/');
        }
    }




    public function _del($id, $rediect = true)
    {

        $data = parent::fetchid('transaction', $id);
        if (!empty($data)) {
            parent::delete('transaction', $id);
            $_SESSION['success'] = "Giao dịch đã được xóa.";
            redirect_to('admin/views/home/');
        } else {
            $_SESSION['error'] = "Giao dịch không không tồn tại";
            redirect_to('admin/views/home/');
        }
    }
}



$actives = new Active();

switch ($_REQUEST['action']) {
    case 'pay':
        # code...
        $pay = $actives->actionPay($_REQUEST);
        break;
    case 'unpaid':
        # code...
        $unpaid = $actives->actionUnpaid($_REQUEST);
        break;

    case 'delete':
        # code...
        $delete = $actives->deleteTransaction($_REQUEST);
        break;

    default:
        # code...
        break;
}
