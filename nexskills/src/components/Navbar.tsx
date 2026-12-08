'use client';

import { useEffect, useState } from 'react';
import Link from 'next/link';
import { BookOpen, LogOut } from 'lucide-react';

interface StudentAccount {
  name: string;
  email: string;
}

export default function Navbar() {
  const [student, setStudent] = useState<StudentAccount | null>(null);

  useEffect(() => {
    const saved = localStorage.getItem('nexskills_student');
    if (saved) setStudent(JSON.parse(saved));
  }, []);

  const handleLogout = () => {
    localStorage.removeItem('nexskills_student');
    setStudent(null);
    window.location.href = '/';
  };

  return (
    <nav className="border-b border-slate-200 bg-white sticky top-0 z-50">
      <div className="max-w-6xl mx-auto px-4 h-16 flex items-center justify-between">
        <Link href="/" className="flex items-center gap-2 font-bold text-xl text-indigo-600">
          <BookOpen className="w-6 h-6" />
          <span>NexSkills</span>
        </Link>

        <div className="flex items-center gap-5 text-sm font-medium text-slate-600">
          <Link href="/courses" className="hover:text-indigo-600 transition">
            All Courses
          </Link>
          <Link href="/dashboard" className="hover:text-indigo-600 transition">
            My Courses
          </Link>

          {student ? (
            <div className="flex items-center gap-3">
              <span className="text-xs text-slate-500 hidden sm:inline">{student.name}</span>
              <button
                onClick={handleLogout}
                className="text-xs border border-slate-300 px-3 py-1.5 rounded-lg hover:bg-slate-100 flex items-center gap-1"
              >
                <LogOut className="w-3.5 h-3.5" /> Sign Out
              </button>
            </div>
          ) : (
            <div className="flex items-center gap-2">
              <Link href="/login" className="hover:text-indigo-600 px-2 py-1.5">
                Log In
              </Link>
              <Link
                href="/register"
                className="bg-indigo-600 text-white px-4 py-2 rounded-lg hover:bg-indigo-700 transition"
              >
                Register
              </Link>
            </div>
          )}
        </div>
      </div>
    </nav>
  );
}
