<?php
use Illuminate\Database\Migrations\Migration;use Illuminate\Database\Schema\Blueprint;use Illuminate\Support\Facades\Schema;
return new class extends Migration{public function up():void{Schema::create('culinary_menu_photos',function(Blueprint $t){$t->engine='InnoDB';$t->id();$t->foreignId('public_content_id')->constrained('public_contents');$t->string('image_path');$t->string('request_key',80)->unique();$t->timestamps();});}public function down():void{Schema::dropIfExists('culinary_menu_photos');}};
