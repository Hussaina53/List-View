<?php

namespace App\Models;

use CodeIgniter\Model;

class ItemsModel extends Model{

    protected $table = 'items';
    protected $allowedFields = ['name,description,price,quantity,created_at,updated_at,created_by,updated_by,is_active'];

    function __construct(){
        $this->db=\Config\Database::connect();
    }

    public function getList($serachParam=array()){
        $result=array('total'=>0);
        $where=array('is_active'=>0);
        $perPage=10;
        $page=!empty($serachParam['page'])?$serachParam['page']:1;
        $offset=($page-1)*$perPage;
        if(isset($serachParam['id']) && !empty($serachParam['id'])){
            $where['id']=$serachParam['id'];
        }
        $builder=$this->db->table('items')->where($where);
        if(isset($serachParam['search']) && !empty($serachParam['search'])){
            $builder->like('name',$serachParam['search']);
            $builder->orLike('description', $serachParam['search']);
        }
        $total = $builder->countAllResults(false);
        $query  = $builder->limit($perPage, $offset)->orderBy('id','desc')->get();
        //pagination
        $pager = \Config\Services::pager();
        $pagination = $pager->makeLinks($page, $perPage, $total,'default_full');
        $result['total']=$total;
        if($query->getNumRows()>0){
            $result['items']=$query->getResultArray();
            $result['pagination']=$pagination;
        }
        return $result;
    }

    public function searchList($postData=''){
        $result=array();
        $where=array('is_active'=>0);
        $builder=$this->db->table('items')->where($where);
        if(isset($postData) && !empty($postData)){
            $builder->like('name',$postData);
            $builder->orLike('description', $postData);
        }
        $query=$builder->get();
        if($query->getNumRows()>0){
            $result=$query->getResultArray();
        }
        return $result;
    }

    public function viewItem($id){
        $result=array();
        $builder=$this->db->table('items');
        if(isset($id) && !empty($id)){
            $builder->where('id',$id);
        }
        $query=$builder->get();
        if($query->getNumRows()>0){
            $result=$query->getRowArray();
        }
        return $result;
    }
//End
}