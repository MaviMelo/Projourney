import { useState, useEffect } from "react"
import type React from "react"
import { ArrowLeft, Eye, EyeOff, Lock, Mail, Unlock, AlertCircle } from "lucide-react"
import { useNavigate, useSearchParams } from "react-router-dom"
import SimpleLink from "../components/common/simpleLink"
import { login, initCsrf, BASE_URL } from '@/lib/api';
import ParticleBackground from "@/components/effects/particleBackground"

interface LoginFormData {
    email: string
    password: string
    rememberMe: boolean
}

export default function LoginPage(): React.ReactElement {

    const navigate = useNavigate();
    const [searchParams] = useSearchParams();

    const [formData, setFormData] = useState<LoginFormData>({
        email: "",
        password: "",
        rememberMe: false,
    })

    const [error, setError] = useState<string | null>(null);
    const [showPassword, setShowPassword] = useState<boolean>(false)
    const [isLoading, setIsLoading] = useState<boolean>(false)

    // Captura erros retornados pelo redirect do handleGoogleCallback (?error=oauth_failed)
    useEffect(() => {
        const oauthError = searchParams.get('error');
        if (oauthError === 'oauth_failed') {
            setError('Falha ao autenticar com o Google. Tente novamente.');
        }
    }, [searchParams]);

    const handleSubmit = async (e: React.FormEvent<HTMLFormElement>): Promise<void> => {
        e.preventDefault()
        setIsLoading(true)
        setError(null)

        try {
            await initCsrf();
            const response = await login(formData.email, formData.password);

            if (response.status !== 'success') {
                throw new Error(response.message || 'Ocorreu um erro na verificação dos dados.')
            }

            navigate('/dashboard')

        } catch (err) {
            const errorMessage = err instanceof Error ? err.message : 'falha na comunicação.';
            setError(errorMessage);
        } finally {
            setIsLoading(false);
        }
    }

    // URL completa para o endpoint redirectToGoogle
    const googleAuthUrl = `${BASE_URL}/v1/auth/google/redirect`;

    return (
        <>
            <ParticleBackground />

            <div className="formPage">

                <div className="backLinkWrap">
                    <SimpleLink to="/" variant="navLink">
                        <div className="backLinkInner">
                            <ArrowLeft className="backLinkIcon" />
                            <span className="backLinkText">Voltar ao início</span>
                        </div>
                    </SimpleLink>
                </div>

                {/* Título Principal */}
                <div className="pageIntro">
                    <h1 className="pageIntroTitle">
                        Bem-vindo de volta!
                    </h1>
                    <p className="pageIntroText">
                        Entre na sua conta para continuar aprendendo
                    </p>
                </div>

                <div className="formCard">

                    <div className="formHeader">
                        <Unlock className="formHeaderIcon" />
                        <h2 className="formHeaderTitle">
                            Entrar na Conta
                        </h2>
                        <p className="formHeaderText">
                            Digite suas credenciais para acessar sua conta
                        </p>
                    </div>

                    <form onSubmit={handleSubmit} className="formBody">

                        {/* Campo de E-mail */}
                        <div className="formField">
                            <label htmlFor="email" className="formLabel">
                                E-mail *
                            </label>
                            <div className="formFieldWrap">
                                <Mail className="formFieldIcon" />
                                <input
                                    id="email"
                                    type="email"
                                    value={formData.email}
                                    onChange={(e: React.ChangeEvent<HTMLInputElement>): void =>
                                        setFormData({ ...formData, email: e.target.value })
                                    }
                                    placeholder="seu@email.com"
                                    required
                                    className="formInput"
                                />
                            </div>
                        </div>

                        {/* Campo de Senha */}
                        <div className="formField">
                            <label htmlFor="password" className="formLabel">
                                Senha *
                            </label>
                            <div className="formFieldWrap">
                                <Lock className="formFieldIcon" />
                                <input
                                    id="password"
                                    type={showPassword ? "text" : "password"}
                                    value={formData.password}
                                    onChange={(e: React.ChangeEvent<HTMLInputElement>): void =>
                                        setFormData({ ...formData, password: e.target.value })
                                    }
                                    placeholder="Sua senha"
                                    required
                                    className="formInput formInputPassword"
                                />
                                <button
                                    type="button"
                                    onClick={(): void => setShowPassword(!showPassword)}
                                    className="formPasswordToggle"
                                >
                                    {showPassword ? <EyeOff /> : <Eye />}
                                </button>
                            </div>
                        </div>

                        <div className="formRow">
                            <label className="formCheckLabel">
                                <input
                                    id="remember"
                                    type="checkbox"
                                    checked={formData.rememberMe}
                                    onChange={(e: React.ChangeEvent<HTMLInputElement>): void =>
                                        setFormData({ ...formData, rememberMe: e.target.checked })
                                    }
                                    className="formCheckbox"
                                />
                                Lembrar de mim
                            </label>

                            <SimpleLink to="#" variant="navLink">
                                Esqueceu a senha?
                            </SimpleLink>
                        </div>

                        {/* Mensagem de Erro formatada */}
                        {error && (
                            <div className="formError">
                                <AlertCircle size={20} />
                                <span className="formFeedbackText">{error}</span>
                            </div>
                        )}

                        <button
                            type="submit"
                            disabled={isLoading}
                            className="formSubmit"
                        >
                            {isLoading ? (
                                <div className="formSubmitLoader">
                                    <div className="formSpinner" />
                                    <span>Entrando...</span>
                                </div>
                            ) : (
                                "Entrar"
                            )}
                        </button>

                        {/* Link de Autenticação com Google (dispara redirectToGoogle -> handleGoogleCallback) */}
                        <a
                            href={googleAuthUrl}
                            className="formSubmit"
                            style={{ display: 'flex', alignItems: 'center', justifyContent: 'center', gap: '8px', textDecoration: 'none' }}
                        >
                            <svg width="18" height="18" viewBox="0 0 24 24">
                                <path fill="#4285F4" d="M23.745 12.27c0-.7-.06-1.4-.19-2.07H12v4.51h6.6c-.29 1.52-1.14 2.82-2.4 3.68v3.05h3.88c2.27-2.09 3.665-5.17 3.665-9.17Z" />
                                <path fill="#34A853" d="M12 24c3.24 0 5.95-1.08 7.93-2.91l-3.88-3.05c-1.08.72-2.45 1.16-4.05 1.16-3.12 0-5.77-2.11-6.72-4.96H1.29v3.14C3.26 21.3 7.31 24 12 24Z" />
                                <path fill="#FBBC05" d="M5.28 14.24c-.24-.72-.38-1.49-.38-2.24s.14-1.52.38-2.24V6.62H1.29C.47 8.24 0 10.06 0 12s.47 3.76 1.29 5.38l3.99-3.14Z" />
                                <path fill="#EA4335" d="M12 4.75c1.77 0 3.35.61 4.6 1.8l3.42-3.42C17.95 1.19 15.24 0 12 0 7.31 0 3.26 2.7 1.29 6.62l3.99 3.14c.95-2.85 3.6-4.96 6.72-4.96Z" />
                            </svg>
                            <span>Continuar com o Google</span>
                        </a>
                    </form>

                    <div className="formFooter">
                        <span>Não tem uma conta?</span>
                        <SimpleLink to="/cadastrar" variant="navLink">
                            Cadastre-se aqui!
                        </SimpleLink>
                    </div>
                </div>
            </div>
        </>
    )
}
