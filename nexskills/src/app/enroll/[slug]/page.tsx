'use client';

import { useState, useEffect, use } from 'react';
import Link from 'next/link';
import { useRouter } from 'next/navigation';
import { ShieldCheck, Smartphone, Lock } from 'lucide-react';
import Navbar from '@/components/Navbar';
import { courses } from '@/data/mockCourses';

interface StudentAccount {
  name: string;
  email: string;
}

export default function EnrollPage({ params }: { params: Promise<{ slug: string }> }) {
  const { slug } = use(params);
  const router = useRouter();
  const course = courses.find((c) => c.slug === slug) || courses[0];

  const [student, setStudent] = useState<StudentAccount | null>(null);
  const [studentName, setStudentName] = useState('');
  const [phone, setPhone] = useState('');
  const [method, setMethod] = useState<'mpesa' | 'card'>('mpesa');
  const [statusMessage, setStatusMessage] = useState('');

  useEffect(() => {
    const raw = localStorage.getItem('nexskills_student');
    if (raw) {
      const parsed: StudentAccount = JSON.parse(raw);
      setStudent(parsed);
      setStudentName(parsed.name || '');
    }
  }, []);

  const handleEnroll = (e: React.FormEvent) => {
    e.preventDefault();
    if (!student) return;

    setStatusMessage(
      method === 'mpesa'
        ? `STK Push prompt sent to ${phone || 'your phone'}. Unlocking ${course.title}...`
        : `Processing card checkout. Unlocking ${course.title}...`
    );

    const paidByUser: Record<string, string[]> = JSON.parse(
      localStorage.getItem('nexskills_paid_by_user') || '{}'
    );
    const currentUserPaid = paidByUser[student.email] || [];
    if (!currentUserPaid.includes(course.slug)) {
      paidByUser[student.email] = [...currentUserPaid, course.slug];
      localStorage.setItem('nexskills_paid_by_user', JSON.stringify(paidByUser));
    }

    if (studentName.trim()) {
      const updatedAccount: StudentAccount = { ...student, name: studentName.trim() };
      localStorage.setItem('nexskills_student', JSON.stringify(updatedAccount));
      localStorage.setItem('nexskills_student_name', studentName.trim());
    }

    setTimeout(() => {
      router.push(`/learn/${course.slug}`);
    }, 900);
  };

  return (
    <div className="min-h-screen bg-slate-50 text-slate-900">
      <Navbar />

      <main className="max-w-3xl mx-auto px-4 py-12">
        <div className="bg-white border border-slate-200 rounded-2xl p-8 shadow-sm">
          <span className="text-xs font-bold uppercase tracking-wider text-indigo-600">Course Checkout</span>
          <h1 className="text-2xl font-extrabold mt-1 mb-2">{course.title}</h1>
          <p className="text-sm text-slate-600 mb-6">
            Total due: <strong className="text-slate-900">KES {course.priceKES.toLocaleString()}</strong> • Unlocks only this course after payment
          </p>

          {!student ? (
            <div className="bg-amber-50 border border-amber-200 rounded-xl p-6 text-center">
              <Lock className="w-6 h-6 text-amber-700 mx-auto mb-2" />
              <h2 className="font-bold text-slate-900 mb-1">Register or Log In First</h2>
              <p className="text-xs text-slate-600 mb-4">
                Create an account first, then pay for the specific course you want to take.
              </p>
              <div className="flex justify-center gap-3">
                <Link
                  href="/register"
                  className="bg-indigo-600 text-white text-xs font-semibold px-4 py-2.5 rounded-lg hover:bg-indigo-700"
                >
                  Register Account
                </Link>
                <Link
                  href="/login"
                  className="bg-white border border-slate-300 text-slate-800 text-xs font-semibold px-4 py-2.5 rounded-lg hover:bg-slate-100"
                >
                  Log In
                </Link>
              </div>
            </div>
          ) : (
            <form onSubmit={handleEnroll} className="space-y-5">
              <div>
                <label className="block text-sm font-medium mb-1">Full Name (for Certificate)</label>
                <input
                  type="text"
                  required
                  value={studentName}
                  onChange={(e) => setStudentName(e.target.value)}
                  className="w-full px-3.5 py-2 border border-slate-300 rounded-lg text-sm"
                />
              </div>

              <div>
                <label className="block text-sm font-medium mb-2">Payment Method</label>
                <div className="grid grid-cols-2 gap-3">
                  <button
                    type="button"
                    onClick={() => setMethod('mpesa')}
                    className={`p-3 rounded-lg border text-sm font-semibold flex items-center justify-center gap-2 ${
                      method === 'mpesa' ? 'border-emerald-600 bg-emerald-50 text-emerald-900' : 'border-slate-300'
                    }`}
                  >
                    <Smartphone className="w-4 h-4" /> M-Pesa
                  </button>
                  <button
                    type="button"
                    onClick={() => setMethod('card')}
                    className={`p-3 rounded-lg border text-sm font-semibold ${
                      method === 'card' ? 'border-indigo-600 bg-indigo-50 text-indigo-900' : 'border-slate-300'
                    }`}
                  >
                    Debit / Credit Card
                  </button>
                </div>
              </div>

              {method === 'mpesa' && (
                <div>
                  <label className="block text-sm font-medium mb-1">M-Pesa Phone Number</label>
                  <input
                    type="tel"
                    required
                    value={phone}
                    onChange={(e) => setPhone(e.target.value)}
                    placeholder="0712 345 678"
                    className="w-full px-3.5 py-2 border border-slate-300 rounded-lg text-sm"
                  />
                </div>
              )}

              <button
                type="submit"
                className="w-full bg-indigo-600 text-white font-semibold py-3 rounded-lg hover:bg-indigo-700 transition"
              >
                Pay & Unlock {course.title} — KES {course.priceKES.toLocaleString()}
              </button>
            </form>
          )}

          {statusMessage && (
            <p className="mt-4 text-sm font-medium text-emerald-700 bg-emerald-50 p-3 rounded-lg">
              {statusMessage}
            </p>
          )}

          <p className="mt-6 text-xs text-slate-400 flex items-center gap-1.5">
            <ShieldCheck className="w-4 h-4 text-emerald-600" />
            Paying for one course unlocks only that course for your account.
          </p>
        </div>
      </main>
    </div>
  );
}
