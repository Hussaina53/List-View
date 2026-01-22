<?php

namespace App\Controllers;
use App\Models\ItemsModel;

class ItemController extends BaseController
{
    function __construct(){
        $this->itemModel=new ItemsModel();
    }

    public function index(){
        $data=array();
        $postData=array();
        $getData=$this->request->getGet();
        $postData['page']=isset($getData['page']) && !empty($getData['page'])?$getData['page']:1;
        $data['itemList']=$this->itemModel->getList($postData);
        $data['view']='list.php';
        $this->loadView($data);
    }

    public function itemSearch(){
        $data=array();
        $postData=$this->request->getPost();
        $data['itemList']=$this->itemModel->getList($postData);
        return json_encode($data);
    }

    public function viewItem($id){
        $data=array();
        $postData=$this->request->getPost();
        $data['itemList']=$this->itemModel->viewItem($id);
        // print_r($data);exit;
        return json_encode($data);
    }
}
