import type { UserData } from '@/types';

const STORAGE_URL = import.meta.env.VITE_BACKEND_URL || 'http://localhost:8000';

export default function GetAvatarSrc(userData: UserData | null | undefined) {
    if (userData?.avatar_url) return userData.avatar_url;
    
    const path = userData?.avatar || 'perfis/default_image.jpg';
    return `${STORAGE_URL}/storag/${path}`;
}