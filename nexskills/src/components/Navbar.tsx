import Link from 'next/link';
import { BookOpen } from 'lucide-react';

export default function Navbar() {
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
        </div>
      </div>
    </nav>
  );
}
