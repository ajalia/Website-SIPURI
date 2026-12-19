<?php
namespace App\Rules;
use Closure;use Illuminate\Contracts\Validation\ValidationRule;
class GoogleMapsUrl implements ValidationRule{public function validate(string $attribute,mixed $value,Closure $fail):void{$p=parse_url($value);$h=strtolower($p['host']??'');$path=$p['path']??'';$valid=($p['scheme']??'')==='https'&&!isset($p['user'])&&!isset($p['pass'])&&(!isset($p['port'])||$p['port']===443)&&((in_array($h,['www.google.com','google.com','www.google.co.id','google.co.id'],true)&&preg_match('~^/maps(?:/|$)~',$path))||(in_array($h,['maps.google.com','maps.google.co.id'],true))||($h==='maps.app.goo.gl'&&preg_match('~^/[A-Za-z0-9]+/?$~',$path))||($h==='goo.gl'&&preg_match('~^/maps/[A-Za-z0-9]+/?$~',$path)));if(!$valid)$fail('Gunakan tautan HTTPS Google Maps resmi yang valid.');}}
