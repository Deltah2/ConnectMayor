import { useEffect, useState } from 'react';
import { useNavigate, useSearchParams } from 'react-router-dom';
import { supabase } from '@/lib/supabaseClient';
import { passwordStrength, isPasswordAcceptable } from '@/lib/password';
import PasswordStrengthBar from '@/components/ui/PasswordStrengthBar';

export default function ResetPassword() {
  const [password, setPassword] = useState('');
  const [confirmPassword, setConfirmPassword] = useState('');
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [message, setMessage] = useState<string | null>(null);
  const [searchParams] = useSearchParams();
  const navigate = useNavigate();

  const pwStrength = passwordStrength(password);
  const passwordOk = isPasswordAcceptable(password);
  const passwordsMatch = password === confirmPassword && password.length > 0;

  useEffect(() => {
    // Verificar que el usuario tenga una sesión válida para reset
    const checkSession = async () => {
      const { data: { session }, error } = await supabase.auth.getSession();
      if (error || !session) {
        setError('Enlace inválido o expirado. Solicita un nuevo enlace de reset.');
        return;
      }
    };

    checkSession();
  }, []);

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setError(null);
    setMessage(null);

    if (!passwordOk) {
      setError('La contraseña no cumple con los requisitos mínimos.');
      return;
    }

    if (!passwordsMatch) {
      setError('Las contraseñas no coinciden.');
      return;
    }

    setLoading(true);

    try {
      const { error } = await supabase.auth.updateUser({
        password: password
      });

      if (error) throw error;

      setMessage('¡Contraseña actualizada exitosamente! Redirigiendo...');

      // Redirigir al perfil después de 2 segundos
      setTimeout(() => {
        navigate('/profile');
      }, 2000);

    } catch (err: any) {
      setError(err?.message ?? 'Error al actualizar la contraseña');
    } finally {
      setLoading(false);
    }
  };

  return (
    <div className="min-h-screen bg-gradient-to-br from-blue-50 to-indigo-100 flex items-center justify-center p-4">
      <div className="max-w-md w-full bg-white rounded-2xl shadow-xl p-8">
        <div className="text-center mb-8">
          <h1 className="text-3xl font-bold text-slate-900 mb-2">Restablecer Contraseña</h1>
          <p className="text-slate-600">Ingresa tu nueva contraseña segura</p>
        </div>

        <form onSubmit={handleSubmit} className="space-y-6">
          <div>
            <label className="block text-sm font-medium text-slate-700 mb-2">
              Nueva Contraseña
            </label>
            <input
              type="password"
              value={password}
              onChange={(e) => setPassword(e.target.value)}
              className="w-full border border-slate-300 rounded-lg px-4 py-3 focus:ring-2 focus:ring-blue-500 focus:border-blue-500 transition-colors"
              placeholder="Ingresa tu nueva contraseña"
              required
            />
            <PasswordStrengthBar password={password} />
          </div>

          <div>
            <label className="block text-sm font-medium text-slate-700 mb-2">
              Confirmar Contraseña
            </label>
            <input
              type="password"
              value={confirmPassword}
              onChange={(e) => setConfirmPassword(e.target.value)}
              className={`w-full border rounded-lg px-4 py-3 focus:ring-2 focus:ring-blue-500 focus:border-blue-500 transition-colors ${
                confirmPassword && !passwordsMatch ? 'border-red-300' : 'border-slate-300'
              }`}
              placeholder="Confirma tu nueva contraseña"
              required
            />
            {confirmPassword && !passwordsMatch && (
              <p className="text-red-600 text-sm mt-1">Las contraseñas no coinciden</p>
            )}
          </div>

          {error && (
            <div className="bg-red-50 border border-red-200 text-red-700 px-4 py-3 rounded-lg text-sm">
              {error}
            </div>
          )}

          {message && (
            <div className="bg-green-50 border border-green-200 text-green-700 px-4 py-3 rounded-lg text-sm">
              {message}
            </div>
          )}

          <button
            type="submit"
            disabled={loading || !passwordOk || !passwordsMatch}
            className="w-full bg-blue-600 text-white rounded-lg py-3 font-medium hover:bg-blue-700 focus:ring-2 focus:ring-blue-500 focus:ring-offset-2 disabled:opacity-50 disabled:cursor-not-allowed transition-colors"
          >
            {loading ? 'Actualizando...' : 'Actualizar Contraseña'}
          </button>
        </form>

        <div className="mt-6 text-center">
          <button
            onClick={() => navigate('/login')}
            className="text-slate-600 hover:text-slate-800 text-sm underline"
          >
            Volver al inicio de sesión
          </button>
        </div>

        <div className="mt-4 p-4 bg-blue-50 rounded-lg">
          <h3 className="text-sm font-medium text-blue-900 mb-2">💡 Consejos para una contraseña segura:</h3>
          <ul className="text-xs text-blue-800 space-y-1">
            <li>• Al menos 8 caracteres</li>
            <li>• Una letra mayúscula</li>
            <li>• Una letra minúscula</li>
            <li>• Un número</li>
            <li>• Un carácter especial (!@#$%^&*)</li>
          </ul>
        </div>
      </div>
    </div>
  );
}
