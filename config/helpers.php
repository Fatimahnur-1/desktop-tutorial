<?php
if (session_status() === PHP_SESSION_NONE) session_start();
function rupiah($n){return 'Rp'.number_format((float)$n,0,',','.');}
function e($s){return htmlspecialchars((string)$s, ENT_QUOTES, 'UTF-8');}
function cart_count(){return array_sum($_SESSION['cart'] ?? []);}
