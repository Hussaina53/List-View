<section>
    <div class="container">
        <div class="row mt-5">
            <div class="col-12 text-end mt-2">
                <!-- <a class="btn btn-dark" href="<?php echo base_url('home/add');?>"><i class="fa-solid fa-plus" style="color: #ffffff;"></i>Add Item</a>
                <button class="btn btn-dark" id="import">Import</button>
                <a href="<?php echo base_url('home/export');?>"><button class="btn btn-dark" id="export">Export(All Data)</button></a> -->
            </div>
        </div>
        <div class="row">
            <div class="col-12">
                <p>Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.</p>
            </div>
        </div>
        <div class="row">
            <div class="col-12 search-container">
                <input type="text" class="search-container-input" id="search-input" value="">
                <button class="btn btn-primary search-container-btn" id="search-functionality">Search</button>
            </div>
        </div>
        <div class="row import-msg-div" style="display:none;">
            <div class="col-12">
                <div class="bg-danger-subtle import-error-msg p-2">
                    <div class="text-end">
                        <button type="button" class="btn-close btn-import-cancel-fail"></button>
                    </div>
                    <div class="import-error-msg-body"></div>
                </div>
                <div class="bg-success-subtle import-success-msg p-2">
                    <div class="text-end">
                        <button type="button" class="btn-close btn-import-cancel-success"></button>
                    </div>
                    <div class="import-success-msg-body"></div>
                </div>
            </div>
        </div>
        <input type="hidden" name="page" value="<?php echo isset($_GET['page']) && !empty($_GET['page'])?$_GET['page']:1;?>" id="page_id">
        <div class="row row-cols-1 row-cols-sm-2 row-cols-md-3 row-cols-lg-4 g-4 old-div">
            <?php
            if(isset($itemList['items']) && !empty($itemList['items'])){
                foreach($itemList['items'] as $item){?>
                    <div class="col card-main-class">
                        <div class="card" id="card-id" data-id="<?php echo $item['id'];?>">
                            <div class="col icon-image-class">
                                <?php if(!empty($item['image'])){?>
                                <img src="<?php echo $item['image'];?>" class="card-img-top" alt="dummy">
                                <?php }else{ ?>
                                <img src="<?php echo base_url('uploads/images/no_image.jpg');?>" class="card-img-top" alt="dummy">
                                <?php } ?>
                            </div>
                            <div class="card-body">
                                <h5 class="card-title"><?php echo $item['name'];?></h5>
                                <p class="card-text"><?php echo $item['description'];?></p>
                            </div>
                        </div>
                    </div>
                <?php }
            } ?>
        </div>
        <div id="pagination" class="row mt-3">
            <div class="col-12 text-center old-pag">
            <!-- Pagination links here -->
                <?php echo !empty($itemList['pagination'])?$itemList['pagination']:'';?>
            </div>
        </div>
        <div class="row row-cols-1 row-cols-sm-2 row-cols-md-3 row-cols-lg-4 g-4 new-div"></div>
        <div id="new-pagination" class="row mt-3"></div>
    </div>
<!-- Delete Modal style="display:none;"-->
    <div class="modal delete-modal" tabindex="-1" value="">
        <div class="modal-dialog modal-sm">
            <div class="modal-content">
                <input type="hidden" class="delete-input-id" value="">
            <div class="modal-header">
                <!-- <h5 class="modal-title">Modal title</h5> -->
                <button type="button" class="btn-close btn-cancel" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <p>Do you want to delete this item?</p>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-danger confirm-delete" data-bs-dismiss="modal">Yes</button>
                <button type="button" class="btn btn-cancel">No</button>
            </div>
            </div>
        </div>
    </div>
    <!-- import modal -->
    <div class="modal import-modal" tabindex="-1" value="">
        <div class="modal-dialog modal-sm">
            <div class="modal-content">
                <input type="hidden" class="delete-input-id" value="">
            <div class="modal-header">
                <!-- <h5 class="modal-title">Modal title</h5> -->
                <button type="button" class="btn-close btn-cancel-import" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <input type="file" name="" class="import-file-class" value="" accept=".csv,.xlsx" id="import-file-id">
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-primary import-submit" data-bs-dismiss="modal">Submit</button>
            </div>
            </div>
        </div>
    </div>
    <!-- view modal -->
    <div class="modal fade" id="viewModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">

                <div class="modal-header">
                    <h5 class="modal-title"></h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="img-src">
                        <img class="card-img-top" id="img-tag" src="" alt="">
                    </div>
                    <div>
                        <p class="desc"></p>
                        <p class="price"></p>
                    </div>
                </div>

                <div class="modal-footer">
                    <button class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                    <!-- <button class="btn btn-primary">Save</button> -->
                </div>

            </div>
        </div>
    </div>
</section>
<script type="text/javascript">
    $(document).ready(function(){
        $('#search-functionality').click(function(){
            var search=$('#search-input').val();
            var pageNo=1;
            ajaxSearch(search,pageNo);
        });

        $(document).on('input','#search-input',function(){//on change and input both events
            var search=$(this).val();
            var pageNo=1;
            ajaxSearch(search,pageNo);
        });

        // $(document).on('click', '.delete-icon', function() {
        //     var id = $(this).data('id');// get the ID
        //     $('.delete-input-id').val(id); 
        //     $('.delete-modal').modal('show');
        // });

        // $(document).on('click','.btn-cancel',function(){
        //     $('.delete-modal').hide();
        // });

        // $(document).on('click','.confirm-delete',function(){
        //     var id=$('.delete-input-id').val();
        //     $.ajax({
        //         url:"<?php echo base_url('home/delete');?>",
        //         type:"post",
        //         dataType:"json",
        //         data:{deleteId:id},
        //         success:function(response){
        //             $('.delete-modal').hide();
        //             window.location.href = "list";
        //         }
        //     })
        // });

        // $(document).on('click','#import',function(){
        //     $('.import-modal').show();
        // });

        // $(document).on('click','.btn-cancel-import',function(){
        //     $('.import-modal').hide();
        // });

        // $(document).on('click','.import-submit',function(){
        //     var fileInput=document.getElementById('import-file-id');
        //     var file=fileInput.files[0];
        //     // console.log(file);
        //     let formData=new FormData();
        //     formData.append("import-file",file);
        //     $.ajax({
        //         url:'<?php echo base_url('home/import')?>',
        //         type:'POST',
        //         dataType:"json",
        //         data:formData,
        //         processData: false,
        //         contentType: false,
        //         success:function(response){
        //             console.log(response);
        //             $('.import-modal').hide();
        //             $('.import-msg-div').show();
        //             $('.import-error-msg .import-error-msg-body').html(response.errorMsg);//puts data into place
        //             $('.import-error-msg').show();//shows the div
        //             $('.import-success-msg .import-success-msg-body').html(response.successMsg);
        //             $('.import-success-msg').show();
        //         }
        //     });
        // });

        // $('.btn-import-cancel-fail').click(function(){
        //     $('.import-error-msg').hide();
        // });

        // $('.btn-import-cancel-success').click(function(){
        //     $('.import-success-msg').hide();
        // });

        function JSPagination(total,page){
            perPage=10;
            var correctPages=Math.ceil(total/perPage);alert(correctPages);
            let newPag = '<div class="col-12 new-pag-class d-flex gap-2"><ul class="pagination">';
            // var firstPage='';
            for(i=1;i<=correctPages;i++){
                if(i!==1 && i!==2 && i!==3){
                    newPag+='<li><a href="<?php echo base_url().'?page=1'; ?>" aria-label="First">'+
					'<span aria-hidden="true">First</span></a>'+
                    '</li>';
                }
                var active='';
                if(page==i){
                    var active='active';
                }
                newPag += '<li><a href="javascript:void(0);" role="button" class="page-link '+active+'" data-page="' + i + '">' + i + '</a></li>';
                if(correctPages>4 && i>=4){
                    j=i+1;
                    newPag+='<li><a href="<?php echo base_url().'?page='; ?>"'+j+' aria-label="Next">'+
					'<span aria-hidden="true">Next</span></a>'+
                    '</li>';
                }
            }
            newPag+='</ul></div>';
            console.log();
            return newPag;
        }

        function ajaxSearch(search,pageNo){
            $('.old-div').hide();
            $('#pagination').hide();
            $(".new-div").empty();
            $("#new-pagination").empty();
            if(search!=null || pageNo!=''){
                var search_url="<?php echo base_url('items/search');?>";
                $.ajax({
                    url:search_url,
                    type:"post",
                    dataType:"json",
                    data:{search:search,page:pageNo},
                    success:function(response){
                        var edit_url='';
                        var itemId=0;
                        var itemImg="<?php echo base_url('uploads/images/no_image.jpg');?>";
                        result=response.itemList.items;
                        console.log(typeof(result));
                        if(result && Object.keys(result).length>0){
                            result.forEach(function(item){
                                console.log(item);
                                edit_url="<?php echo base_url('home/edit');?>";
                                itemId = item.id ? item.id : 0;
                                itemImg=item.image?item.image:"<?php echo base_url('uploads/images/no_image.jpg');?>";
                                var newDiv='<div class="col-12"><div class="card" id="card-id" data-id="'+item.id+'">'+
                                    '<div class="col icon-image-class">'+
                                    '<img src="'+itemImg+'" class="card-img-top" alt="dummy"></div>'+
                                    '<div class="card-body"><h5 class="card-title">'+item.name+'</h5>'+
                                    '<p class="card-text">'+item.name+'</p>'+
                                    '</div></div></div>';
                                $('.new-div').append(newDiv);
                            });
                            var newPAg2=JSPagination(response.itemList.total,pageNo);
                            $('#new-pagination').html(newPAg2);
                        }else{
                            var newDiv='<div class="col-12 text-center" style="width: 100%;">No records found.</div>';
                            $('.new-div').append(newDiv);
                        }
                    }
                });
            }
        }

        $(document).on('click', '#new-pagination .new-pag-class .page-link', function(e) {
            let page = $(this).data('page');
            let search = $('#search-input').val();
            ajaxSearch(search,page);
        });

        $(document).on('click','#card-id',function(){
            var id=$(this).attr('data-id');
            viewCard(id);
        });

        function viewCard(id){
            var view_url="<?php echo base_url('items/view');?>"+"/"+id;
            $.ajax({
                url:view_url,
                type:"get",
                dataType:"json",
                success:function(res){
                    var response=res.itemList;
                    const modal = new bootstrap.Modal(document.getElementById('viewModal'));
                    
                    $('#viewModal .modal-title').text(response.name);
                    var image=response.image;
                    if(!response.image || response.image==="null"){
                        image="<?php echo base_url('uploads/images/no_image.jpg');?>";
                    }
                    $('#viewModal #img-tag').attr('src', image);
                    $('#viewModal .desc').text(response.description);
                    var price="Rs."+response.price+response.quantity;
                    $('#viewModal .price').text(price);
                    modal.show();
                }
            });
        }
    });
</script>