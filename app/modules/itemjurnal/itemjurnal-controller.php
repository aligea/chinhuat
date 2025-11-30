<?php
//-- router
$app->get('/itemjurnal', 'getview')->name('itemjurnal-view');
$app->post('/itemjurnal', 'postview')->name('itemjurnal-view');

$app->get('/itemjurnal/add', 'getadd')->name('itemjurnal-insert');
$app->post('/itemjurnal/add', 'postadd')->name('itemjurnal-insert');

$app->get('/itemjurnal/edit/:id', 'getedit')->name('itemjurnal-update');
$app->post('/itemjurnal/edit/:id', 'postedit')->name('itemjurnal-update');

$app->post('/itemjurnal/data', 'fetchdata')->name('itemjurnal-view-query');
$app->post('/itemjurnal/validate', 'validate')->name('novalidate');
$app->post('/itemjurnal/query-insert', 'insertdata')->name('itemjurnal-insert-query');
$app->post('/itemjurnal/query-update', 'updatedata')->name('itemjurnal-update-query');
$app->post('/itemjurnal/query-delete', 'deletedata')->name('itemjurnal-delete-query');
$app->post('/itemjurnal/query-delete-selected-items', 'deleteSelectedItems')->name('room-delete-query');

//-- controller
function postedit($id){
	require_once basepath.'/libraries/smarty/Smarty.class.php';
	
	$smarty = newSmarty();
	$data = izy::load('tb_jurnal_item', $id);
	$smarty->assign('datakategori', fetchKategori());
	$smarty->assign('data', $data);
	$smarty->display(basepath.'/modules/itemjurnal/edit-itemjurnal.tpl');
}

function getedit($id){
	require_once basepath.'/libraries/smarty/Smarty.class.php';
	
	$smarty = newSmarty();

	$data = izy::load('tb_jurnal_item', $id);
	$smarty->assign('datakategori', fetchKategori());
	$smarty->assign('data', $data);
	$smarty->assign('content', basepath.'/modules/itemjurnal/edit-itemjurnal.tpl');
	$smarty->display(basepath."/modules/main.tpl");
}

function deletedata(){
	$app = \Slim\Slim::getInstance();
	$request = $app->request();

	$dataid = $request->params('id');
	
	$result = "";
	izy::begin();
	try {
		izy::exec('delete from tb_jurnal_item where id=?', array($dataid));	
		
		izy::commit();
		$result = 'berhasil';
	} catch(Exception $e) {
		izy::rollback();
		$result = $e->getMessage();
	}
	echo $result;
}

function deleteSelectedItems(){
	$app = \Slim\Slim::getInstance();
	$request = $app->request();
	izy::begin();
	try {
		$dataid = $request->params('dataid');
		foreach ($dataid as $key => $value) {
			izy::exec('delete from tb_jurnal_item where id=?', array($value));
		}
		
		izy::commit();
		$result = 'berhasil';
	} catch(Exception $e) {
		izy::rollback();
		$result = $e->getMessage();
	}
	echo $result;
}

function insertdata(){
	$app = \Slim\Slim::getInstance();
	$request = $app->request();

	$obj = izy::dispense('tb_jurnal_item');
	$obj->kode_item = $request->params('kode_item');
	$obj->kodekategori = $request->params('kodekategori');
	$obj->alias = trim($obj->kode_item.$obj->kodekategori);
	$obj->nama_item = $request->params('nama_item');
	$obj->jenis = $request->params('jenis');
	$obj->keterangan = $request->params('keterangan');
	$obj->insertby = json_encode(array('by'=>$_SESSION['login_admin']['username'], 'on'=>date('Y-m-d G:i:s')));
	$obj->updateby = $obj->insertby;

	$result = "";
	izy::begin();
	try {
		izy::store($obj);
		
		izy::commit();
		$result = 'berhasil';
	} catch(Exception $e) {
		izy::rollback();
		$result = $e->getMessage();
	}
	echo $result;
}

function updatedata(){
	$app = \Slim\Slim::getInstance();
	$request = $app->request();

	$obj = izy::load('tb_jurnal_item', $request->params('id'));
	$obj->kode_item = $request->params('kode_item');
	$obj->kodekategori = $request->params('kodekategori');
	$obj->alias = trim($obj->kode_item.$obj->kodekategori);
	$obj->nama_item = $request->params('nama_item');
	$obj->jenis = $request->params('jenis');
	$obj->keterangan = $request->params('keterangan');
	$obj->updateby = json_encode(array('by'=>$_SESSION['login_admin']['username'], 'on'=>date('Y-m-d G:i:s')));

	
	$result = "";
	izy::begin();
	try {
		izy::store($obj);
		
		izy::commit();
		$result = 'berhasil';
	} catch(Exception $e) {
		izy::rollback();
		$result = $e->getMessage();
	}
	echo $result;
}

function validate(){
	$app = \Slim\Slim::getInstance();
	$request = $app->request();

	$id = $request->params('id');

	$arrayToJs = array();
	$i = 0;
	
	$row = izy::findOne('tb_jurnal_item', 'kode_item=?', array($request->params('kode_item')));
	if($row->id >0 && $row->id != $id){
		$arrayToJs[$i][0] = 'kode_item';
		$arrayToJs[$i][1] = false;
		$arrayToJs[$i][2] = "This name is already taken.!";
	}else{
		$arrayToJs[$i][0] = 'kode_item';
		$arrayToJs[$i][1] = true;
	}
	
	echo json_encode($arrayToJs);	
};

function postadd(){
	require_once basepath.'/libraries/smarty/Smarty.class.php';
	
	$smarty = newSmarty();

	$smarty->assign('datakategori', fetchKategori());
	
	$smarty->display(basepath.'/modules/itemjurnal/add-itemjurnal.tpl');
}

function getadd(){
	require_once basepath.'/libraries/smarty/Smarty.class.php';
	
	$smarty = newSmarty();

	$smarty->assign('datakategori', fetchKategori());	

	$smarty->assign('content', basepath.'/modules/itemjurnal/add-itemjurnal.tpl');
	$smarty->display(basepath."/modules/main.tpl");
}

function fetchdata(){
	$app = \Slim\Slim::getInstance();
	$request = $app->request();

	$barisdiinginkan = $request->params('jumlahbaris');
	$filterdata = $request->params('pilihfilter');
	$halaman = $request->params('halaman');
	$cari = $request->params('cari');

	$limitmulai = ($halaman == 1) ? 0 : ($halaman * $barisdiinginkan) - $barisdiinginkan;
	$limit_query = "LIMIT $limitmulai," . $barisdiinginkan;
	$filter_query = ($filterdata != "") ? " AND $filterdata  LIKE  '%$cari%' " : "";

	$db = mysqliConnection();
	$sql = "SELECT *
	FROM tb_jurnal_item A 
	WHERE A.id IS NOT NULL $filter_query
	ORDER BY A.kodekategori ASC
	";
	$rs = $db->query($sql) or die($db->error);

	$jumlahdata = $rs->num_rows;
	$jumlahhalaman = ceil($jumlahdata / $barisdiinginkan);

	$databody = izy::getAll($sql.$limit_query);
	$datasetting["jumlahdata"] = $jumlahdata;
	$datasetting["jumlahhalaman"] = $jumlahhalaman;

	$result = array();
	$result['datahead'] = array();
	$result['databody'] = $databody;
	$result['datasetting'] = $datasetting;
	echo json_encode($result);
}

function postview(){
	require_once basepath.'/libraries/smarty/Smarty.class.php';
	
	$smarty = newSmarty();
	$smarty->display(basepath.'/modules/itemjurnal/view-itemjurnal.tpl');
}

function getview(){
	require_once basepath.'/libraries/smarty/Smarty.class.php';
	
	$smarty = newSmarty();
	$smarty->assign('content', basepath.'/modules/itemjurnal/view-itemjurnal.tpl');
	$smarty->display(basepath."/modules/main.tpl");
}

function fetchKategori(){
	return izy::getAll("SELECT kodekategori, namakategori FROM tb_jurnal_kategori_item ORDER BY kodekategori ASC");
}

?>