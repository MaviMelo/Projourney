<?php

namespace Database\Seeders;

use App\Models\Trail;
use Illuminate\Database\Seeder;

class TrailSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $trails = [
            [
                'name' => 'Desenvolvimento Mobile',
                'description' => 'Fundamentos de Kotlin e desenvolvimento de aplicativos Android com Jetpack Compose.',
            ],
            [
                'name' => 'Desenvolvimento Backend',
                'description' => 'Base de programação, bancos de dados e construção de aplicações e APIs no servidor.',
            ],
            [
                'name' => 'Desenvolvimento Full Stack (Web)',
                'description' => 'Formação integrada em frontend, backend, banco de dados e projetos web.',
            ],
            [
                'name' => 'Desenvolvimento Web (Node.js)',
                'description' => 'Desenvolvimento web com JavaScript, Node.js, APIs REST e React.',
            ],
            [
                'name' => 'Interconexão e Serviços de Redes (ISR)',
                'description' => 'Fundamentos de redes, endereçamento, protocolos e comunicação entre dispositivos.',
            ],
            [
                'name' => 'Gerenciamento de Banco de Dados (SQL)',
                'description' => 'Modelagem, consulta e administração de bancos de dados relacionais com SQL.',
            ],
            [
                'name' => 'Computação em Nuvem (Cloud Computing)',
                'description' => 'Conceitos de computação em nuvem, contêineres e orquestração de aplicações.',
            ],
            [
                'name' => 'Administração de Sistemas (SysAdmin)',
                'description' => 'Redes, administração de sistemas operacionais e operação de aplicações em contêineres.',
            ],
            [
                'name' => 'Desenvolvimento Frontend (Web)',
                'description' => 'Fundamentos de HTML, CSS, JavaScript, acessibilidade e construção de interfaces web.',
            ],
            [
                'name' => 'Inteligência Artificial com Python',
                'description' => 'Fundamentos de Python e ciência da computação antes do estudo de algoritmos de inteligência artificial.',
            ],
            [
                'name' => 'Segurança da Informação',
                'description' => 'Fundamentos de redes e proteção de contas, dados, sistemas e privacidade.',
            ],
            [
                'name' => 'DevOps e Infraestrutura',
                'description' => 'Conteinerização e orquestração para empacotamento, implantação e operação de aplicações.',
            ],
        ];

        foreach ($trails as $trail) {
            Trail::updateOrCreate(
                [
                    'name' => $trail['name'],
                    'user_id' => null,
                ],
                $trail
            );
        }
    }
}
