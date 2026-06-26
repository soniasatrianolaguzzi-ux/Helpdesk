import { useState, useEffect, useCallback } from 'react';

export function UserManagement({ createUser, listUsers, updateUserRole, deleteUser, currentUserId }) {
  const [users, setUsers] = useState([]);
  const [loading, setLoading] = useState(true);
  const [message, setMessage] = useState(null);

  // Formulario
  const [name, setName] = useState('');
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [role, setRole] = useState('user');
  const [creating, setCreating] = useState(false);

  const cargarUsuarios = useCallback(async () => {
    setLoading(true);
    const result = await listUsers();
    if (result.ok) {
      setUsers(result.users);
    } else {
      setMessage({ type: 'error', text: result.error });
    }
    setLoading(false);
  }, [listUsers]);

  useEffect(() => {
    cargarUsuarios();
  }, [cargarUsuarios]);

  const handleCreate = async (e) => {
    e.preventDefault();
    setCreating(true);
    setMessage(null);

    if (!name.trim() || !email.trim() || password.length < 6) {
      setMessage({ type: 'error', text: 'Completa todos los campos. La contraseña debe tener al menos 6 caracteres.' });
      setCreating(false);
      return;
    }

    const result = await createUser(name, email, password, role);

    if (result.ok) {
      setMessage({ type: 'success', text: `Usuario "${name}" creado correctamente.` });
      setName('');
      setEmail('');
      setPassword('');
      setRole('user');
      await cargarUsuarios();
    } else {
      setMessage({ type: 'error', text: result.error });
    }

    setCreating(false);
  };

  const handleChangeRole = async (userId, newRole) => {
    if (userId === currentUserId) {
      alert('No puedes cambiar tu propio rol.');
      return;
    }
    const result = await updateUserRole(userId, newRole);
    if (result.ok) {
      await cargarUsuarios();
    } else {
      alert('Error: ' + result.error);
    }
  };

  const handleDelete = async (userId, userName) => {
    if (userId === currentUserId) {
      alert('No puedes eliminarte a ti mismo.');
      return;
    }
    if (!confirm(`¿Seguro que quieres eliminar el perfil de "${userName}"?`)) return;
    
    const result = await deleteUser(userId);
    if (result.ok) {
      setMessage({ type: 'success', text: `Perfil de "${userName}" eliminado.` });
      await cargarUsuarios();
    } else {
      alert('Error: ' + result.error);
    }
  };

  return (
    <div className="space-y-8">
      <h1 className="text-2xl font-bold text-slate-800">Gestión de Usuarios</h1>

      {/* Formulario de creación */}
      <section className="bg-white rounded-lg shadow p-6">
        <h2 className="text-lg font-semibold mb-4">Crear nuevo usuario</h2>
        
        <form onSubmit={handleCreate} className="grid grid-cols-1 md:grid-cols-2 gap-4">
          <input
            type="text"
            placeholder="Nombre completo"
            value={name}
            onChange={(e) => setName(e.target.value)}
            className="border rounded px-3 py-2"
            required
          />
          <input
            type="email"
            placeholder="Email"
            value={email}
            onChange={(e) => setEmail(e.target.value)}
            className="border rounded px-3 py-2"
            required
          />
          <input
            type="password"
            placeholder="Contraseña (mín. 6 caracteres)"
            value={password}
            onChange={(e) => setPassword(e.target.value)}
            className="border rounded px-3 py-2"
            minLength={6}
            required
          />
          <select
            value={role}
            onChange={(e) => setRole(e.target.value)}
            className="border rounded px-3 py-2"
          >
            <option value="user">Usuario final</option>
            <option value="admin">Administrador</option>
          </select>

          <button
            type="submit"
            disabled={creating}
            className="md:col-span-2 bg-[#fb2c36] text-white py-2 rounded hover:bg-[#e0252f] disabled:opacity-50"
          >
            {creating ? 'Creando...' : 'Crear usuario'}
          </button>
        </form>

        {message && (
          <p className={`mt-4 p-3 rounded ${
            message.type === 'error' 
              ? 'bg-red-100 text-red-800' 
              : 'bg-green-100 text-green-800'
          }`}>
            {message.text}
          </p>
        )}
      </section>

      {/* Lista de usuarios */}
      <section className="bg-white rounded-lg shadow p-6">
        <h2 className="text-lg font-semibold mb-4">
          Usuarios existentes ({users.length})
        </h2>

        {loading ? (
          <p>Cargando...</p>
        ) : (
          <div className="overflow-x-auto">
            <table className="w-full text-left">
              <thead className="border-b">
                <tr>
                  <th className="py-2 px-3">Nombre</th>
                  <th className="py-2 px-3">Email</th>
                  <th className="py-2 px-3">Rol</th>
                  <th className="py-2 px-3">Acciones</th>
                </tr>
              </thead>
              <tbody>
                {users.map((u) => (
                  <tr key={u.id} className="border-b hover:bg-slate-50">
                    <td className="py-2 px-3">
                      {u.name}
                      {u.id === currentUserId && (
                        <span className="ml-2 text-xs text-blue-600">(tú)</span>
                      )}
                    </td>
                    <td className="py-2 px-3 text-slate-600">{u.email}</td>
                    <td className="py-2 px-3">
                      <select
                        value={u.role}
                        onChange={(e) => handleChangeRole(u.id, e.target.value)}
                        disabled={u.id === currentUserId}
                        className="border rounded px-2 py-1 text-sm"
                      >
                        <option value="user">Usuario</option>
                        <option value="admin">Admin</option>
                      </select>
                    </td>
                    <td className="py-2 px-3">
                      <button
                        onClick={() => handleDelete(u.id, u.name)}
                        disabled={u.id === currentUserId}
                        className="text-red-600 hover:text-red-800 disabled:opacity-30 disabled:cursor-not-allowed"
                      >
                        Eliminar
                      </button>
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>

            {users.length === 0 && (
              <p className="text-center py-4 text-slate-500">No hay usuarios.</p>
            )}
          </div>
        )}
      </section>
    </div>
  );
}