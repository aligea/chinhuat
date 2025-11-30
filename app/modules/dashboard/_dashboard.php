<?php
//-- router
$app->get('/dashboard', 'viewdashboard')->name('dashboard-view');
$app->post('/dashboard', 'postdashboard')->name('dashboard-view');
$app->map('/dashboard/saldo', function(){
	$row = izy::findOne('tb_setting');
	echo $row->saldo;
})->name('dashboard-view')->via('POST', 'GET');
$app->map('/dashboard/tutupbulan', 'tutupbulan')->via('POST', 'GET')->name('dashboard-view');

//-- controller
function postdashboard(){
	require_once basepath.'/libraries/smarty/Smarty.class.php';
	
	$smarty = newSmarty();
	$smarty->assign('transaksi_info', transaksi_info());
	$smarty->display(basepath.'/modules/dashboard/post-dashboard.tpl');
}
function viewdashboard(){
	require_once basepath.'/libraries/smarty/Smarty.class.php';
	
	$smarty = newSmarty();
	$smarty->assign('transaksi_info', transaksi_info());
	$smarty->assign('content', basepath.'/modules/dashboard/post-dashboard.tpl');
	$smarty->display(basepath."/modules/main.tpl");
}

function transaksi_info(){
	$transaaksi_info = array();
	$row = izy::getRow("SELECT COUNT(id) as jumlahtransaksi 
		FROM tb_jurnal_transaksi 
		WHERE MONTH(tanggal)=? AND YEAR(tanggal)=?",
		array(intval(date('m')), 
			intval(date('Y'))
		)
	);
	$transaaksi_info['jumlahtransaksi'] = $row['jumlahtransaksi'];

	$row = izy::getRow("SELECT SUM(jumlah) as jumlahdebit 
		FROM tb_jurnal_transaksi 
		WHERE jenis = 0  AND MONTH(tanggal)=? AND YEAR(tanggal)=?",
		array(intval(date('m')), intval(date('Y'))));
	$transaaksi_info['jumlahdebit'] = $row['jumlahdebit'];

	$row = izy::getRow("SELECT SUM(jumlah) as jumlahkredit 
		FROM tb_jurnal_transaksi 
		WHERE jenis = 1  AND MONTH(tanggal)=? AND YEAR(tanggal)=?",
		array(intval(date('m')), intval(date('Y'))));
	$transaaksi_info['jumlahkredit'] = $row['jumlahkredit'];
	return $transaaksi_info;
}


function tutupbulan(){
	//-- deklarasi variabel umum
	$app = \Slim\Slim::getInstance();
	$request = $app->request();
	$month = $request->params('bulan');
	$year = $request->params('tahun');
	$date1 = date('Y-m-d', strtotime("$year-$month-01"));
	$openbalance_date = date('Y-m-d', strtotime(date("Y-m-d", strtotime($date1)) . " +1 month"));
	$saldo_sebelumnya = izy::findOne('tb_jurnal_saldo', 'tanggal=?', array($date1));
	
	//-- inisiasi objek jurnal saldo
	$cekrow = izy::getRow("SELECT id FROM tb_jurnal_saldo WHERE tanggal=?", array($openbalance_date));
	$saldo = izy::load('tb_jurnal_saldo', $cekrow['id']);
	$saldo->tanggal = $openbalance_date;
	$saldo->total = floatval($saldo_sebelumnya->total);

	//-- hitung berapa saldo, setelah akumulasi alur debit kredit transaksi
	$datatransaksi = izy::find('tb_jurnal_transaksi', 'MONTH(tanggal)=? AND YEAR(tanggal)=? ORDER BY tanggal ASC', array($month, $year));
	foreach ($datatransaksi as $transaksi) {
		if($transaksi->jenis == 0){
			//-- berarti debit
			$saldo->total += $transaksi->jumlah;
		}else{
			$saldo->total -= $transaksi->jumlah;
		}		
	}

	//-- setelah itu dapat saldo tutup bulan, lalu saldo tsb jadif saldo akhir walau tutup bulannya di bulan jauh sebelumnya.
	$setting = izy::findOne('tb_setting');
	$setting->saldo = $saldo->total;

	$result = "";
	izy::begin();
	try {
		izy::store($saldo);
		izy::store($setting);
		
		izy::commit();
		$result = 'berhasil';
	} catch(Exception $e) {
		izy::rollback();
		$result = $e->getMessage();
	}
	echo $result;
}
?>