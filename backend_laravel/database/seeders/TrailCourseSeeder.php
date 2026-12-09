<?php

namespace Database\Seeders;

use App\Models\Course;
use App\Models\Trail;
use App\Models\TrailCourse;
use Illuminate\Database\Seeder;

class TrailCourseSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $trailCourses = [
            'Desenvolvimento Mobile' => [
                'Android Basics with Compose',
            ],
            'Desenvolvimento Backend' => [
                'CS50x — Introduction to Computer Science',
                'CS50P — Introduction to Programming with Python',
                'PHP',
                'C#',
                'A Tour of Go',
                'CS50 SQL — Introduction to Databases',
                'freeCodeCamp — Back End Development and APIs',
                'CS50 Web — Web Programming with Python and JavaScript',
            ],
            'Desenvolvimento Full Stack (Web)' => [
                'CS50x — Introduction to Computer Science',
                'MDN — Learn Web Development',
                'The Odin Project — Foundations',
                'CS50 SQL — Introduction to Databases',
                'PHP',
                'CS50 Web — Web Programming with Python and JavaScript',
                'Full Stack Open',
            ],
            'Desenvolvimento Web (Node.js)' => [
                'MDN — Learn Web Development',
                'The Odin Project — Foundations',
                'freeCodeCamp — Back End Development and APIs',
                'Full Stack Open',
            ],
            'Interconexão e Serviços de Redes (ISR)' => [
                'Cisco Networking Basics',
            ],
            'Gerenciamento de Banco de Dados (SQL)' => [
                'CS50 SQL — Introduction to Databases',
                'freeCodeCamp — Relational Database',
            ],
            'Computação em Nuvem (Cloud Computing)' => [
                'Microsoft Azure Fundamentals — Cloud Concepts',
                'Docker Get Started',
                'Kubernetes Basics',
            ],
            'Administração de Sistemas (SysAdmin)' => [
                'Cisco Networking Basics',
                'Administração Avançada de Sistemas Operacionais',
                'Docker Get Started',
                'Kubernetes Basics',
            ],
            'Desenvolvimento Frontend (Web)' => [
                'MDN — Learn Web Development',
                'The Odin Project — Foundations',
            ],
            'Inteligência Artificial com Python' => [
                'CS50P — Introduction to Programming with Python',
                'CS50x — Introduction to Computer Science',
                'CS50AI — Introduction to Artificial Intelligence with Python',
            ],
            'Segurança da Informação' => [
                'Cisco Networking Basics',
                'CS50 Cybersecurity — Introduction to Cybersecurity',
            ],
            'DevOps e Infraestrutura' => [
                'Docker Get Started',
                'Kubernetes Basics',
            ],
        ];

        foreach ($trailCourses as $trailName => $courseNames) {
            $trail = Trail::where('name', $trailName)
                ->whereNull('user_id')
                ->firstOrFail();

            foreach ($courseNames as $index => $courseName) {
                $course = Course::where('name', $courseName)
                    ->whereNull('user_id')
                    ->firstOrFail();

                TrailCourse::updateOrCreate(
                    [
                        'trail_id' => $trail->id,
                        'course_id' => $course->id,
                    ],
                    [
                        'position' => $index + 1,
                    ]
                );
            }
        }
    }
}
