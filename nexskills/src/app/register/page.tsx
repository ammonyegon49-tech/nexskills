'use client';

import { useState } from 'react';
import Link from 'next/link';
import { useRouter } from 'next/navigation';
import Navbar from '@/components/Navbar';

export default function RegisterPage() {
  const router = useRouter();
  const [name, setName] = useState('');
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [message, setMessage] = useState('');

  const handleRegister = (e: React.FormEvent) => {
    e.preventDefault();

    const account = { name: name.trim(), email: email.trim().toLowerCase(), password };
    localStorage.setItem('nexskills_student', JSON.stringify(account));
    localStorage.setItem('nexskills_student_name', name.trim());

    setMessage('Account created. Select a course and complete payment to unlock access.');
    setTimeout(() => {
      router.push('/courses');
    }, 800);
  };

  return (
    <div className="min-h-screen bg-slate-50 text-slate-900">
      <Navbar />

      <main className="max-w-md mx-auto px-4 py-14">
        <div className="bg-white border border-slate-200 rounded-2xl p-8 shadow-sm">
          <h1 className="text-2xl font-extrabold mb-1">Create Your NexSkills Account</h1>
          <p className="text-sm text-slate-600 mb-6">
            Registering creates your profile. Course content unlocks after payment.
          </p>

          <form onSubmit={handleRegister} className="space-y-4">
            <div>
              <label className="block text-sm font-medium mb-1">Full Name</label>
              <input
                type="text"
                required
                value={name}
                onChange={(e) => setName(e.target.value)}
                placeholder="Ammon Kipngeno"
                className="w-full px-3.5 py-2 border border-slate-300 rounded-lg text-sm"
              />
            </div>

            <div>
              <label className="block text-sm font-medium mb-1">Email Address</label>
              <input
                type="email"
                required
                value={email}
                onChange={(e) => setEmail(e.target.value)}
                placeholder="student@example.com"
                className="w-full px-3.5 py-2 border border-slate-300 rounded-lg text-sm"
              />
            </div>

            <div>
              <label className="block text-sm font-medium mb-1">Password</label>
              <input
                type="password"
                required
                minLength={6}
                value={password}
                onChange={(e) => setPassword(e.target.value)}
                placeholder="At least 6 characters"
                className="w-full px-3.5 py-2 border border-slate-300 rounded-lg text-sm"
              />
            </div>

            <button
              type="submit"
              className="w-full bg-indigo-600 text-white font-semibold py-2.5 rounded-lg hover:bg-indigo-700 transition"
            >
              Create Account
            </button>
          </form>

          {message && (
            <p className="mt-4 text-xs font-medium text-indigo-700 bg-indigo-50 p-3 rounded-lg">
              {message}
            </p>
          )}

          <p className="mt-6 text-xs text-slate-500 text-center">
            Already registered?{' '}
            <Link href="/login" className="text-indigo-600 font-semibold hover:underline">
              Log in here
            </Link>
          </p>
        </div>
      </main>
    </div>
  );
}
