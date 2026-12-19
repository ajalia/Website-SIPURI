<?php
namespace App\Models;use Illuminate\Database\Eloquent\Model;
class CulinaryMenu extends Model{protected $guarded=['id'];protected function casts():array{return ['price'=>'integer'];}public function content(){return $this->belongsTo(PublicContent::class,'public_content_id');}public function imageUrl(){return $this->image_path?route('public-content.image',['filename'=>basename($this->image_path)]):null;}}
