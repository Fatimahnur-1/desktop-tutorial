<?php
require '../config/koneksi.php'; require '../config/helpers.php';
if(empty($_SESSION['admin_id'])){header('Location: login.php');exit;}
$allowed=[
 'brand'=>['brand','kd_brand','nm_brand','keterangan'],
 'kategori'=>['kategori','kd_kategori','nm_kategori','keterangan'],
 'warna'=>['warna','kd_warna','nm_warna',null],
 'ukuran'=>['ukuran','kd_ukuran','nm_ukuran','keterangan'],
 'distributor'=>['distributor','kd_distributor','nm_distributor','alamat']
];
$t=$_GET['t']??'brand'; if(!isset($allowed[$t]))$t='brand';
[$table,$pk,$field,$extra]=$allowed[$t];
$edit=null;
if(isset($_GET['edit'])){$s=$pdo->prepare("SELECT * FROM `$table` WHERE `$pk`=?");$s->execute([(int)$_GET['edit']]);$edit=$s->fetch();}
if($_SERVER['REQUEST_METHOD']==='POST'){
 $id=(int)($_POST['id']??0);$name=trim($_POST['nama']??'');$desc=trim($_POST['extra']??'');
 if($name!==''){
  if($id){if($extra){$s=$pdo->prepare("UPDATE `$table` SET `$field`=?,`$extra`=? WHERE `$pk`=?");$s->execute([$name,$desc,$id]);}else{$s=$pdo->prepare("UPDATE `$table` SET `$field`=? WHERE `$pk`=?");$s->execute([$name,$id]);}}
  else{if($extra){$s=$pdo->prepare("INSERT INTO `$table` (`$field`,`$extra`) VALUES (?,?)");$s->execute([$name,$desc]);}else{$s=$pdo->prepare("INSERT INTO `$table` (`$field`) VALUES (?)");$s->execute([$name]);}}
 }
 header("Location: master.php?t=".urlencode($t));exit;
}
if(isset($_GET['hapus'])){try{$s=$pdo->prepare("DELETE FROM `$table` WHERE `$pk`=?");$s->execute([(int)$_GET['hapus']]);}catch(Exception $e){}header("Location: master.php?t=".urlencode($t));exit;}
$rows=$pdo->query("SELECT * FROM `$table` ORDER BY `$pk` DESC")->fetchAll();
?>
<!doctype html><html lang="id"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Master <?=e($t)?></title><link rel="stylesheet" href="../assets/style.css"></head><body><div class="admin-layout"><aside class="sidebar"><div class="logo">SOLEA.</div><a href="index.php">Overview</a><a href="produk.php">Data Produk</a><?php foreach(array_keys($allowed) as $x):?><a href="master.php?t=<?=$x?>"><?=ucfirst($x)?></a><?php endforeach;?><a href="../index.php">Lihat Toko ↗</a><a href="logout.php">Logout</a></aside><main class="admin-main"><h1 style="font:700 34px 'Playfair Display'">Master <?=ucfirst(e($t))?></h1><div class="panel"><h2><?=$edit?'Edit':'Tambah'?> <?=e($t)?></h2><form method="post" class="formrow"><input type="hidden" name="id" value="<?=e($edit[$pk]??'')?>"><input name="nama" placeholder="Nama <?=e($t)?>" value="<?=e($edit[$field]??'')?>" required><?php if($extra):?><input name="extra" placeholder="<?=e($extra)?>" value="<?=e($edit[$extra]??'')?>"><?php endif;?><button class="btn"><?=$edit?'UPDATE':'TAMBAH'?></button><?php if($edit):?><a class="btn" href="master.php?t=<?=$t?>">BATAL</a><?php endif;?></form></div><div class="panel"><table><tr><th>Kode</th><th>Nama</th><?php if($extra):?><th><?=e($extra)?></th><?php endif;?><th>Aksi</th></tr><?php foreach($rows as $r):?><tr><td><?=$r[$pk]?></td><td><?=e($r[$field])?></td><?php if($extra):?><td><?=e($r[$extra])?></td><?php endif;?><td><a href="master.php?t=<?=$t?>&edit=<?=$r[$pk]?>">Edit</a> | <a href="master.php?t=<?=$t?>&hapus=<?=$r[$pk]?>" onclick="return confirm('Hapus data ini?')">Hapus</a></td></tr><?php endforeach;?></table></div></main></div></body></html>
