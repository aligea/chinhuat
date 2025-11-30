<div class="page-header">
  <h3>Edit Item Jurnal</h3>
</div>
<form class="form-horizontal" id="inputform" name="inputform" method="post" action="{$baseurl}/itemjurnal/validate">
<input type="hidden" id="id" name="id" value="{$data.id}" />
  <div class="row">
    <div class="col-md-6">
      
      <div class="form-group">
        <label class="control-label col-md-4" for="kodekategori">Kategori</label>
        <div class="col-md-8">
          <select id="kodekategori" name="kodekategori" class="form-control">
          {foreach from=$datakategori item=kat}  
             <option value="{$kat.kodekategori}" {if $data.kodekategori == $kat.kodekategori} selected="selected" {/if}>{$kat.kodekategori} - {$kat.namakategori}</option>
          {/foreach}
          </select>
        </div>
      </div>
      
      <div class="form-group">
        <label class="control-label col-md-4" for="kode_item">Kode</label>
        <div class="col-md-8">
          <input type="text" name="kode_item" id="kode_item" placeholder="" class="validate[required] form-control" value="{$data.kode_item}" />
        </div>
      </div>
      
      <div class="form-group">
        <label class="control-label col-md-4" for="nama_item">Nama</label>
        <div class="col-md-8">
          <input type="text" name="nama_item" id="nama_item" placeholder="" class="validate[required] form-control" value="{$data.nama_item}" />
        </div>
      </div>
      
      <div class="form-group">
        <label class="control-label col-md-4" for="nama_item">Jenis item jurnal</label>
        <div class="col-md-8">
          <select id="jenis" name="jenis" class="form-control">
            <option value="0" {if $data.jenis == '0'}selected="selected"{/if}>Debit</option>
            <option value="1" {if $data.jenis == '1'}selected="selected"{/if}>Kredit</option>
          </select>
        </div>
      </div>
      
      
      <div class="form-group">
        <label class="control-label col-md-4" for="keterangan">Keterangan</label>
        <div class="col-md-8">
          <textarea id="keterangan" name="keterangan" class="form-control">{$data.keterangan}</textarea>
        </div>
      </div>
      
      <div class="box-footer" align="right">
          <button type="submit" class="btn btn-primary" name="btnSubmit">Simpan</button>
          <button type="button" class="btn btn-default" onclick="ajaxpage('{$baseurl}/itemjurnal', 'Data Kategori Item Jurnal')" title="View Data"><i class="fa fa-list"></i></button>
      </div>
    </div>
    <div class="col-md-6">
      
      
      
    </div>
  </div>
  
</form>
<script>
$(document).ready(function(){
  $("#inputform").validationEngine({
    ajaxFormValidation : true,
	onBeforeAjaxFormValidation : function(formElm){
	  disableThisForm(formElm);
	},
	onAjaxFormComplete : function(status, form, json, options){
	  activateThisForm(form);
	  if(status === true){
	    submitForm(form);
	  }
	}
  });
  
});

function submitForm(formElm){
  var konfirm = confirm('Yakin simpan data ini?');
  if(!konfirm){
    return false;
  }  
  $.ajax({
    url : '{$baseurl}/itemjurnal/query-update',	
    type:'POST',
	data : $(formElm).serialize(),
	beforeSend : function(){
	  disableThisForm(formElm);
	},
	complete : function(){
	  activateThisForm(formElm);
	},
	error : function(response){
	  toastr["error"](response.statusText);
	},
	success: function(response){
	  var result = $.trim(response);
	  if(result == 'berhasil'){
	    toastr["success"]("Berhasil disimpan.");
		//$(formElm)[0].reset();
	  }else{
	  	toastr["error"](response);
	  }
	}
  });
}
function disableThisForm(formElm){
	var btnsave = $(formElm).find("[type=submit]");
	btnsave.attr('disabled', 'disabled');
	$('#loader-form').show();
}
function activateThisForm(formElm){
	var btnsave = $(formElm).find("[type=submit]");
	btnsave.removeAttr('disabled', 'disabled');
	$('#loader-form').hide();
}
</script>
