<?php

namespace Database\Seeders;

use App\Models\Course;
use Illuminate\Database\Seeder;

class CourseSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $courses = [
            [
                'name' => 'PHP',
                'level' => 'básico',
                'link_course' => 'https://www.cursoemvideo.com/curso/php-basico/',
                'provider' => 'Curso em Vídeo',
                'language' => 'Português',
                'description' => 'Introdução à sintaxe e aos fundamentos do PHP para desenvolvimento web. O curso é disponibilizado gratuitamente; a emissão de certificado pode exigir inscrição e está sujeita às condições da plataforma. Informações verificadas em 08/12/2026; condições podem mudar.',
            ],
            [
                'name' => 'C#',
                'level' => 'intermediário',
                'link_course' => 'https://learn.microsoft.com/pt-br/training/paths/get-started-c-sharp-part-1/',
                'provider' => 'Microsoft Learn',
                'language' => 'Português',
                'description' => 'Roteiro introdutório de C# com sintaxe, variáveis, fluxo de controle e exercícios. O treinamento no Microsoft Learn é gratuito. Não inclui exame nem certificação Microsoft, oferecidos separadamente. Informações verificadas em 08/12/2026; condições podem mudar.',
            ],
            [
                'name' => 'A Tour of Go',
                'level' => 'básico',
                'link_course' => 'https://go.dev/tour/',
                'provider' => 'Go',
                'language' => 'Inglês',
                'description' => 'Introdução interativa à linguagem Go, com sintaxe, tipos, funções, métodos, interfaces e concorrência. O conteúdo é gratuito. A página oficial não informa emissão de certificado. Informações verificadas em 08/12/2026; condições podem mudar.',
            ],
            [
                'name' => 'Administração Avançada de Sistemas Operacionais (Profº. Adriano H. de Melo)',
                'level' => 'avançado',
                'link_course' => 'https://github.com/adrianohmf/ADM-Avan-ada-de-SO#administra%C3%A7%C3%A3o-avan%C3%A7ada-de-sistemas-operacionais',
                'provider' => 'Material acadêmico no GitHub',
                'language' => 'Português',
                'description' => 'Material de estudo sobre administração avançada de sistemas operacionais. Disponibilizado em repositório público, sem certificado vinculado ao conteúdo. Informações verificadas em 08/12/2026; condições podem mudar.',
            ],
            [
                'name' => 'CS50x — Introduction to Computer Science',
                'level' => 'básico',
                'link_course' => 'https://cs50.harvard.edu/x/',
                'provider' => 'Harvard University',
                'language' => 'Inglês',
                'description' => 'Introdução à ciência da computação e à programação, com abstração, algoritmos, estruturas de dados, C, Python, SQL e desenvolvimento web. O conteúdo OpenCourseWare é gratuito. O certificado verificado do edX é separado e pago; o certificado do CS50 segue requisitos próprios. Informações verificadas em 08/12/2026; condições podem mudar.',
            ],
            [
                'name' => 'CS50 SQL — Introduction to Databases',
                'level' => 'intermediário',
                'link_course' => 'https://cs50.harvard.edu/sql/',
                'provider' => 'Harvard University',
                'language' => 'Inglês',
                'description' => 'Modelagem, consulta e administração de bancos de dados relacionais com SQL, incluindo SQLite, MySQL e PostgreSQL. O conteúdo é gratuito. As opções de certificado seguem os requisitos publicados pelo CS50 e pelas plataformas parceiras. Informações verificadas em 08/12/2026; condições podem mudar.',
            ],
            [
                'name' => 'CS50 Web — Web Programming with Python and JavaScript',
                'level' => 'intermediário',
                'link_course' => 'https://cs50.harvard.edu/web/',
                'provider' => 'Harvard University',
                'language' => 'Inglês',
                'description' => 'Desenvolvimento de aplicações web com Python, JavaScript, Django, SQL, APIs e interfaces de usuário. Recomenda-se concluir CS50x ou ter experiência prévia com programação. O conteúdo é gratuito; certificados seguem os requisitos do CS50 e das plataformas parceiras. Informações verificadas em 08/12/2026; condições podem mudar.',
            ],
            [
                'name' => 'Full Stack Open',
                'level' => 'intermediário',
                'link_course' => 'https://fullstackopen.com/en/',
                'provider' => 'University of Helsinki',
                'language' => 'Inglês',
                'description' => 'Desenvolvimento web moderno com JavaScript, React, Node.js, APIs, testes e bancos de dados, com exercícios práticos. O conteúdo é gratuito. Certificado e créditos acadêmicos dependem da conclusão dos exercícios e das regras da universidade. Informações verificadas em 08/12/2026; condições podem mudar.',
            ],
            [
                'name' => 'The Odin Project — Foundations',
                'level' => 'básico',
                'link_course' => 'https://www.theodinproject.com/paths/foundations/courses/foundations',
                'provider' => 'The Odin Project',
                'language' => 'Inglês',
                'description' => 'Currículo introdutório de desenvolvimento web com HTML, CSS, JavaScript, Git e projetos práticos. O conteúdo é gratuito e aberto. O projeto não oferece certificado formal. Informações verificadas em 08/12/2026; condições podem mudar.',
            ],
            [
                'name' => 'freeCodeCamp — Back End Development and APIs',
                'level' => 'intermediário',
                'link_course' => 'https://www.freecodecamp.org/learn/back-end-development-and-apis/',
                'provider' => 'freeCodeCamp',
                'language' => 'Inglês',
                'description' => 'Desenvolvimento de aplicações e APIs com Node.js, Express, npm, MongoDB e Mongoose. O conteúdo e a certificação são gratuitos, condicionados aos projetos exigidos e às regras de honestidade acadêmica da plataforma. Informações verificadas em 08/12/2026; condições podem mudar.',
            ],
            [
                'name' => 'freeCodeCamp — Relational Database',
                'level' => 'intermediário',
                'link_course' => 'https://www.freecodecamp.org/learn/relational-database/',
                'provider' => 'freeCodeCamp',
                'language' => 'Inglês',
                'description' => 'Prática com Bash, PostgreSQL, SQL e Git por meio de exercícios e projetos. O conteúdo e a certificação são gratuitos, condicionados aos projetos exigidos e às regras de honestidade acadêmica da plataforma. Informações verificadas em 08/12/2026; condições podem mudar.',
            ],
            [
                'name' => 'Cisco Networking Basics',
                'level' => 'básico',
                'link_course' => 'https://www.netacad.com/courses/networking-basics',
                'provider' => 'Cisco Networking Academy',
                'language' => 'Inglês',
                'description' => 'Fundamentos de redes, dispositivos, protocolos, endereçamento e comunicação entre sistemas. A página oficial identifica o curso on-line como gratuito. Eventuais distintivos ou comprovações de conclusão não equivalem a uma certificação profissional Cisco. Informações verificadas em 08/12/2026; condições podem mudar.',
            ],
            [
                'name' => 'Microsoft Azure Fundamentals — Cloud Concepts',
                'level' => 'básico',
                'link_course' => 'https://learn.microsoft.com/pt-br/training/paths/microsoft-azure-fundamentals-describe-cloud-concepts/',
                'provider' => 'Microsoft Learn',
                'language' => 'Português',
                'description' => 'Conceitos de computação em nuvem, modelos de serviço e implantação e introdução aos serviços do Azure. O treinamento é gratuito. O exame AZ-900 e a certificação Microsoft são separados e não estão incluídos gratuitamente. Informações verificadas em 08/12/2026; condições podem mudar.',
            ],
            [
                'name' => 'Android Basics with Compose',
                'level' => 'básico',
                'link_course' => 'https://developer.android.com/courses/android-basics-compose/course',
                'provider' => 'Google',
                'language' => 'Inglês',
                'description' => 'Curso autoguiado de Kotlin e desenvolvimento Android com Jetpack Compose, incluindo interfaces, REST, Room, SQL e WorkManager. A página consultada não confirmou explicitamente gratuidade integral nem emissão de certificado; consulte as condições atuais antes de divulgar esses benefícios. Informações verificadas em 08/12/2026; condições podem mudar.',
            ],
            [
                'name' => 'MDN — Learn Web Development',
                'level' => 'básico',
                'link_course' => 'https://developer.mozilla.org/en-US/docs/Learn_web_development',
                'provider' => 'MDN Web Docs',
                'language' => 'Inglês',
                'description' => 'Trilha de aprendizagem de desenvolvimento web com HTML, CSS, JavaScript, acessibilidade e ferramentas. O material educacional é aberto e gratuito. Não há certificado formal associado ao conteúdo. Informações verificadas em 08/12/2026; condições podem mudar.',
            ],
            [
                'name' => 'CS50P — Introduction to Programming with Python',
                'level' => 'básico',
                'link_course' => 'https://cs50.harvard.edu/python/',
                'provider' => 'Harvard University',
                'language' => 'Inglês',
                'description' => 'Introdução à programação com Python, incluindo funções, variáveis, condicionais, laços, exceções, bibliotecas, testes e expressões regulares. O conteúdo é gratuito. As opções de certificado seguem os requisitos publicados pelo CS50 e pelas plataformas parceiras. Informações verificadas em 08/12/2026; condições podem mudar.',
            ],
            [
                'name' => 'CS50AI — Introduction to Artificial Intelligence with Python',
                'level' => 'avançado',
                'link_course' => 'https://cs50.harvard.edu/ai/',
                'provider' => 'Harvard University',
                'language' => 'Inglês',
                'description' => 'Conceitos e algoritmos de inteligência artificial com projetos em Python. Pré-requisito: CS50x ou pelo menos um ano de experiência com Python. O conteúdo é gratuito; certificados seguem os requisitos do CS50 e das plataformas parceiras. Informações verificadas em 08/12/2026; condições podem mudar.',
            ],
            [
                'name' => 'CS50 Cybersecurity — Introduction to Cybersecurity',
                'level' => 'intermediário',
                'link_course' => 'https://cs50.harvard.edu/cybersecurity/',
                'provider' => 'Harvard University',
                'language' => 'Inglês',
                'description' => 'Introdução à segurança da informação para públicos técnicos e não técnicos, abordando proteção de contas, dados, sistemas e privacidade. O conteúdo é gratuito; certificados seguem os requisitos do CS50 e das plataformas parceiras. Informações verificadas em 08/12/2026; condições podem mudar.',
            ],
            [
                'name' => 'Docker Get Started',
                'level' => 'básico',
                'link_course' => 'https://docs.docker.com/get-started/',
                'provider' => 'Docker',
                'language' => 'Inglês',
                'description' => 'Material prático oficial sobre imagens, contêineres, Dockerfile, volumes, redes e publicação de aplicações. O conteúdo é gratuito. Trata-se de documentação e tutorial prático, sem certificado associado. Informações verificadas em 08/12/2026; condições podem mudar.',
            ],
            [
                'name' => 'Kubernetes Basics',
                'level' => 'intermediário',
                'link_course' => 'https://kubernetes.io/docs/tutorials/kubernetes-basics/',
                'provider' => 'Kubernetes',
                'language' => 'Inglês; Português; Outros*.',
                'description' => 'Tutorial oficial sobre clusters, implantações, pods, serviços, escalonamento e atualização de aplicações no Kubernetes. O conteúdo é gratuito e não inclui exames ou certificações CNCF. Informações verificadas em 08/12/2026; condições podem mudar.',
            ],
        ];

        foreach ($courses as $course) {
            Course::updateOrCreate(
                [
                    'name' => $course['name'],
                    'user_id' => null,
                ],
                $course
            );
        }
    }
}
