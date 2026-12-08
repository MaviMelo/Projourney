<?php

namespace Database\Seeders;

use App\Models\Trail;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class TrailSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        Trail::create([
            'name' => 'Trilha Teste (p/ deletar)',
        ]);

        Trail::firstOrCreate([
            'name' => 'Desenvolvimento Mobile',
        ]);

        Trail::insert([
            ['name' => 'Desenvolvimento Backend'],
            ['name' => 'Desenvolvimento Full Stack (Web)'],
            ['name' => 'Desenvolvimento Web (Node.JS)'],
            ['name' => 'Interconexão e Serviçoes de Redes (ISR)'],
            ['name' => 'Gerenciamento de Banco de Dados (SQL)'],
            ['name' => 'Computação em Nuven (Cloud Computing)'],
            ['name' => 'Administração de Sistemas (SysAdmin)'],
        ]);
    }
}
