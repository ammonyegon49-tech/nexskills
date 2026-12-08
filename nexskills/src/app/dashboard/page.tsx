'use client';

import { useEffect, useState } from 'react';
import Link from 'next/link';
import { Award, PlayCircle, Lock } from 'lucide-react';
import Navbar from '@/components/Navbar';
import { courses } from '@/data/mockCourses';

interface StudentAccount {
  name: string;
  email: string;
}

export default function DashboardPage() {
  const [student, setStudent] = useState<StudentAccount | null>(null);
  const [paidSlugs, setPaidSlugs] = useState<string[]>([]);
  const [progressMap, setProgressMap] = useState<Record<string, string[]>>({});
  const [certCourseTitle, setCertCourseTitle] = useState<string | null>(null);

  useEffect(() => {
    const rawStudent = localStorage.getItem('nexskills_student');
    if (!rawStudent) {
      setStudent(null);
      setPaidSlugs([]);
      return;
    }

    const parsedStudent: StudentAccount = JSON.parse(rawStudent);
    setStudent(parsedStudent);

    const paidByUser: Record<string, string[]> = JSON.parse(
      localStorage.getItem('nexskills_paid_by_user') || '{}'
    );
    setPaidSlugs(paidByUser[parsedStudent.email] || []);

    const progressByUser: Record<string, Record<string, string[]>> = JSON.parse(
      localStorage.getItem('nexskills_progress_by_user') || '{}'
    );
    setProgressMap(progressByUser[parsedStudent.email] || {});
  }, []);

  const unlockedCourses = courses.filter((c) => paidSlugs.includes(c.slug));

  return (
    <div className="min-h-screen bg-slate-50 text-slate-900">
      <Navbar />

      <main className="max-w-5xl mx-auto px-4 py-12">
        <div className="flex flex-wrap items-center justify-between gap-4 mb-8">
          <div>
            <h1 className="text-3xl font-extrabold">My Paid Courses</h1>
            <p className="text-slate-600 text-sm mt-1">
              {student
                ? `Signed in as ${student.name} (${student.email}) — only courses you paid for appear here.`
                : 'Account required to view paid courses.'}
            </p>
          </div>
          <Link href="/courses" className="text-sm font-semibold text-indigo-600 hover:underline">
            + Browse Courses
          </Link>
        </div>

        {!student ? (
          <div className="bg-white border border-slate-200 rounded-xl p-10 text-center">
            <Lock className="w-7 h-7 text-slate-400 mx-auto mb-3" />
            <h2 className="text-lg font-bold mb-1">Sign In Required</h2>
            <p className="text-slate-600 text-sm mb-5">
              Register or log in, then pay for a course to access it.
            </p>
            <div className="flex justify-center gap-3">
              <Link
                href="/register"
                className="bg-indigo-600 text-white px-5 py-2.5 rounded-lg text-sm font-semibold hover:bg-indigo-700"
              >
                Register
              </Link>
              <Link
                href="/login"
                className="border border-slate-300 text-slate-800 px-5 py-2.5 rounded-lg text-sm font-semibold hover:bg-slate-100"
              >
                Log In
              </Link>
            </div>
          </div>
        ) : unlockedCourses.length === 0 ? (
          <div className="bg-white border border-slate-200 rounded-xl p-10 text-center">
            <Lock className="w-7 h-7 text-amber-600 mx-auto mb-3" />
            <h2 className="text-lg font-bold mb-1">No Paid Courses Yet</h2>
            <p className="text-slate-600 text-sm mb-5">
              Your account is active, but you have not paid for any course yet.
            </p>
            <Link
              href="/courses"
              className="inline-block bg-indigo-600 text-white px-5 py-2.5 rounded-lg text-sm font-semibold hover:bg-indigo-700"
            >
              Choose a Course to Pay For
            </Link>
          </div>
        ) : (
          <div className="grid md:grid-cols-2 gap-6">
            {unlockedCourses.map((course) => {
              const doneIds = progressMap[course.slug] || [];
              const percent = Math.round((doneIds.length / course.lessons.length) * 100);
              const isComplete = percent === 100;

              return (
                <div key={course.id} className="bg-white border border-slate-200 rounded-xl p-6 flex flex-col justify-between">
                  <div>
                    <span className="text-xs font-semibold uppercase text-indigo-600">{course.category}</span>
                    <h2 className="text-xl font-bold mt-1 mb-3">{course.title}</h2>
                    <div className="flex justify-between text-xs text-slate-500 mb-1.5">
                      <span>Completion</span>
                      <span>{percent}%</span>
                    </div>
                    <div className="w-full h-2.5 bg-slate-100 rounded-full overflow-hidden mb-5">
                      <div className="h-full bg-emerald-500 transition-all" style={{ width: `${percent}%` }} />
                    </div>
                  </div>

                  <div className="flex items-center gap-3">
                    <Link
                      href={`/learn/${course.slug}`}
                      className="flex-1 bg-indigo-600 text-white text-sm font-semibold py-2.5 rounded-lg hover:bg-indigo-700 flex items-center justify-center gap-2"
                    >
                      <PlayCircle className="w-4 h-4" /> Continue Learning
                    </Link>
                    {isComplete && (
                      <button
                        onClick={() => setCertCourseTitle(course.title)}
                        className="px-4 py-2.5 bg-amber-100 text-amber-900 text-sm font-semibold rounded-lg hover:bg-amber-200 flex items-center gap-1.5"
                      >
                        <Award className="w-4 h-4" /> Certificate
                      </button>
                    )}
                  </div>
                </div>
              );
            })}
          </div>
        )}

        {certCourseTitle && student && (
          <div className="mt-10 bg-white border-2 border-indigo-600 rounded-2xl p-8 text-center shadow-md">
            <p className="text-xs font-bold uppercase tracking-widest text-indigo-600 mb-2">
              NexSkills Certificate of Completion
            </p>
            <h3 className="text-2xl font-extrabold mb-2">{student.name}</h3>
            <p className="text-sm text-slate-600 mb-4">
              has successfully completed <strong>{certCourseTitle}</strong>.
            </p>
            <button
              onClick={() => window.print()}
              className="bg-slate-900 text-white px-4 py-2 rounded-lg text-xs font-semibold hover:bg-slate-800 mr-3"
            >
              Print / Save PDF
            </button>
            <button
              onClick={() => setCertCourseTitle(null)}
              className="text-xs text-slate-500 hover:underline"
            >
              Close
            </button>
          </div>
        )}
      </main>
    </div>
  );
}
