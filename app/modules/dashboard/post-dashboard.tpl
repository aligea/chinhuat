<div class="page-header">
<h1>{$allsettings.nama} - {$allsettings.metatitle}</h1>
</div>

<div class="row">
  <div class="col-lg-3 col-sm-6">
    <!-- small box -->
    <div class="small-box bg-aqua">
      <div class="inner">
        <h4>Rp. {number_format($setting.saldo)}</h4>
        <p>Saldo saat ini</p>
      </div>
      <div class="icon"> <i class="ion ion-bag"></i> </div>
      <a class="small-box-footer" href="#">More info <i class="fa fa-arrow-circle-right"></i></a> </div>
  </div>
  <!-- ./col -->
  <div class="col-lg-3 col-sm-6">
    <!-- small box -->
    <div class="small-box bg-green">
      <div class="inner">
        <h4>{number_format($transaksi_info.jumlahtransaksi)} transaksi</h4>
        <p>Transaksi jurnal bulan ini.</p>
      </div>
      <div class="icon"> <i class="ion ion-stats-bars"></i> </div>
      <a class="small-box-footer" href="#">More info <i class="fa fa-arrow-circle-right"></i></a> </div>
  </div>
  <!-- ./col -->
  <div class="col-lg-3 col-sm-6">
    <!-- small box -->
    <div class="small-box bg-yellow">
      <div class="inner">
        <h4>Rp. {number_format($transaksi_info.jumlahdebit)}</h4>
        <p>Total debet bulan ini.</p>
      </div>
      <div class="icon"> <i class="ion ion-person-add"></i> </div>
      <a class="small-box-footer" href="#">More info <i class="fa fa-arrow-circle-right"></i></a> </div>
  </div>
  <!-- ./col -->
  <div class="col-lg-3 col-sm-6">
    <!-- small box -->
    <div class="small-box bg-red">
      <div class="inner">
        <h4>Rp. {number_format($transaksi_info.jumlahkredit)}</h4>
        <p>Total kredit bulan ini.</p>
      </div>
      <div class="icon"> <i class="ion ion-pie-graph"></i> </div>
      <a class="small-box-footer" href="#">More info <i class="fa fa-arrow-circle-right"></i></a> </div>
  </div>
  <!-- ./col -->
</div>

<div class="row">
<div class="col-xs-12">
<form class="form-inline" id="frmlaporan" name="frmlaporan" method="post" action="javascript:return;">
<div class="input-group">
<select name="bulan" id="bulan" title="Pilih bulan" class="form-control">
{for $x=1 to 12}
	<option value="{$x}" {if $x == date('m')} selected="selected" {/if}>{date('F', strtotime("01-$x-2015"))}</option>
{/for}
</select>
</div>
<div class="input-group">
<select name="tahun" id="tahun" title="Pilih tahun" class="form-control">
	{for $tahun=2015 to (2015+5)}
	<option value="{$tahun}" {if $tahun == date('Y')} selected="selected" {/if}>{$tahun}</option>
    {/for}
</select>
</div>

<button type="button" class="btn" title="Tutup bulan" onclick="tutupbulan()"><i class="fa fa-check"></i> Tutup Bulan / Penyesuaian Saldo</button>
</form>
<script>
function tutupbulan(){
	$.ajax({
	  type : 'POST',
	  url : '{$baseurl}/dashboard/tutupbulan',
	  data : $('#frmlaporan').serialize(),
	  beforeSend : function(){
	    $('#loader').show();
	  },
	  complete : function(){
	    $('#loader').hide();
	  },
	  error : function(response){
	    toastr["error"](response.statusText);
	  },
	  success: function(response){
	    var result = $.trim(response);
		if(result == 'berhasil'){
		  toastr["success"]("Berhasil di update.");
		  loadSaldo();
		}else{
		  toastr["error"](response);
		}
	  }	
	});
}
</script>
</div>
</div>

<!--
<div class="row" align="right"><button type="button" class="btn btn-default" onclick="$('#developer-info').slideToggle();">Informasi pengembang software</button></div>

<div class="row" id="developer-info" style="display:none;">
  <div class="col-xs-12">
    <div class="page-header">
      <h3><a href="http://izywebstore.com" target="_blank">Mitra Jaya Solusindo</a></h3>
    </div>
    <dl>
      <dt>Address.</dt>
      <dd>Lantai 2 Blok SS 36 No.7-8 Paladium Mall.</dd>
      <dt>Phone.</dt>
      <dd>+62 821 6864 5151</dd>
      <dt>Email.</dt>
      <dd><a href="mailto:it@mjsolusindo.com">it@mjsolusindo.com</a>, <a href="mailto:support@mjsolusindo.com">support@mjsolusindo.com</a>, <a href="mailto:cs@mjsolusindo.com">cs@mjsolusindo.com</a></dd>
      <dt>Yahoo Messanger.</dt>
      <dd><a href="ymsgr:sendim?izystore01" title="Izy Satu">izystore01</a>, <a href="ymsgr:sendim?izystore02" title="Izy Dua">izystore02</a>, <a href="ymsgr:sendim?izystore03" title="Izy Tiga">izystore03</a></dd>
    </dl>
  </div>
</div>
-->