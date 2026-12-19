<?php
namespace App\Models;use Illuminate\Database\Eloquent\Model;
class CulinaryMenuPhoto extends Model{protected $guarded=['id'];public function content(){return $this->belongsTo(PublicContent::class,'public_content_id');}public function imageUrl(){return route('public-content.image',['filename'=>basename($this->image_path)]);}}
