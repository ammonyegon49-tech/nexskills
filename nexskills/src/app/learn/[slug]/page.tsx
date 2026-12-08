'use client';

import { useState, useEffect, use } from 'react';
import Link from 'next/link';
import { CheckCircle, Circle, ArrowLeft, Play, Award, Lock } from 'lucide-react';
import { courses } from '@/data/mockCourses';

interface StudentAccount {
  name: string;
  email: string;
}

export default function ClassroomPage({ params }: { params: Promise<{ slug: string }> }) {
  const { slug } = use(params);
  const course = courses.find((c) => c.slug === slug) || courses[0];

  const [student, setStudent] = useState<StudentAccount | null>(null);
  const [hasAccess, setHasAccess] = useState<boolean | null>(null);
  const [activeLessonIndex, setActiveLessonIndex] = useState(0);
  const [completedIds, setCompletedIds] = useState<string[]>([]);

  useEffect(() => {
    const rawStudent = localStorage.getItem('nexskills_student');
    if (!rawStudent) {
      setStudent(null);
      setHasAccess(false);
      return;
    }

    const parsedStudent: StudentAccount = JSON.parse(rawStudent);
    setStudent(parsedStudent);

    const paidByUser: Record<string, string[]> = JSON.parse(
      localStorage.getItem('nexskills_paid_by_user') || '{}'
    );
    const userPaidSlugs = paidByUser[parsedStudent.email] || [];
    setHasAccess(userPaidSlugs.includes(course.slug));

    const progressByUser: Record<string, Record<string, string[]>> = JSON.parse(
      localStorage.getItem('nexskills_progress_by_user') || '{}'
    );
    const userProgress = progressByUser[parsedStudent.email]?.[course.slug] || [];
    setCompletedIds(userProgress);
  }, [course.slug]);

  if (hasAccess === null) {
    return <div className="min-h-screen bg-slate-950 text-slate-400 p-8">Checking course access...</div>;
  }

  if (!hasAccess) {
    return (
      <div className="min-h-screen bg-slate-950 text-white flex items-center justify-center p-4">
        <div className="max-w-md w-full bg-slate-900 border border-slate-800 rounded-2xl p-8 text-center">
          <Lock className="w-8 h-8 text-amber-400 mx-auto mb-3" />
          <h1 className="text-xl font-bold mb-2">This Course Is Not Paid For</h1>
          <p className="text-sm text-slate-400 mb-6">
            {student
              ? `Your account (${student.email}) has not paid for ${course.title}. Only courses you pay for can be opened.`
              : `Register or log in, then pay for ${course.title} to unlock access.`}
          </p>
          <div className="flex flex-col sm:flex-row gap-3 justify-center">
            <Link
              href={`/enroll/${course.slug}`}
              className="bg-indigo-600 text-white text-sm font-semibold px-4 py-2.5 rounded-lg hover:bg-indigo-700"
            >
              Pay for This Course (KES {course.priceKES.toLocaleString()})
            </Link>
            <Link
              href="/dashboard"
              className="border border-slate-700 text-slate-200 text-sm font-semibold px-4 py-2.5 rounded-lg hover:bg-slate-800"
            >
              My Paid Courses
            </Link>
          </div>
          <Link href={`/courses/${course.slug}`} className="inline-block mt-5 text-xs text-slate-400 hover:underline">
            ← Back to Syllabus
          </Link>
        </div>
      </div>
    );
  }

  const currentLesson = course.lessons[activeLessonIndex];
  const progressPercent = Math.round((completedIds.length / course.lessons.length) * 100);

  const toggleComplete = (lessonId: string) => {
    if (!student) return;
    setCompletedIds((prev) => {
      const updated = prev.includes(lessonId)
        ? prev.filter((id) => id !== lessonId)
        : [...prev, lessonId];

      const progressByUser: Record<string, Record<string, string[]>> = JSON.parse(
        localStorage.getItem('nexskills_progress_by_user') || '{}'
      );
      if (!progressByUser[student.email]) {
        progressByUser[student.email] = {};
      }
      progressByUser[student.email][course.slug] = updated;
      localStorage.setItem('nexskills_progress_by_user', JSON.stringify(progressByUser));
      return updated;
    });
  };

  return (
    <div className="min-h-screen bg-slate-950 text-white flex flex-col">
      <header className="h-14 border-b border-slate-800 px-4 flex items-center justify-between bg-slate-900">
        <div className="flex items-center gap-4">
          <Link href={`/courses/${course.slug}`} className="text-slate-400 hover:text-white flex items-center gap-1 text-sm">
            <ArrowLeft className="w-4 h-4" /> Back
          </Link>
          <span className="font-semibold text-sm md:text-base truncate">{course.title}</span>
        </div>
        <div className="flex items-center gap-4 text-xs">
          <Link href="/dashboard" className="text-indigo-400 hover:underline flex items-center gap-1">
            <Award className="w-3.5 h-3.5" /> Dashboard
          </Link>
          <span className="text-slate-400">Progress: {progressPercent}%</span>
          <div className="w-24 h-2 bg-slate-800 rounded-full overflow-hidden">
            <div className="h-full bg-emerald-500 transition-all" style={{ width: `${progressPercent}%` }} />
          </div>
        </div>
      </header>

      <div className="flex-1 grid lg:grid-cols-4">
        <div className="lg:col-span-3 p-4 md:p-8 flex flex-col">
          <div className="aspect-video bg-black rounded-xl overflow-hidden border border-slate-800 mb-6">
            <video
              key={currentLesson.videoUrl}
              controls
              className="w-full h-full object-cover"
              src={currentLesson.videoUrl}
            />
          </div>

          <div className="flex flex-wrap items-center justify-between gap-4 border-b border-slate-800 pb-6">
            <div>
              <h1 className="text-2xl font-bold">{currentLesson.title}</h1>
              <p className="text-slate-400 text-sm mt-1">{currentLesson.summary}</p>
            </div>
            <button
              onClick={() => toggleComplete(currentLesson.id)}
              className={`px-4 py-2 rounded-lg text-sm font-semibold flex items-center gap-2 transition ${
                completedIds.includes(currentLesson.id)
                  ? 'bg-emerald-600 text-white'
                  : 'bg-indigo-600 hover:bg-indigo-700 text-white'
              }`}
            >
              <CheckCircle className="w-4 h-4" />
              {completedIds.includes(currentLesson.id) ? 'Completed' : 'Mark as Complete'}
            </button>
          </div>
        </div>

        <aside className="border-l border-slate-800 bg-slate-900 p-4">
          <h2 className="font-bold text-sm uppercase tracking-wider text-slate-400 mb-4">
            Course Lessons
          </h2>
          <div className="space-y-2">
            {course.lessons.map((lesson, index) => {
              const isActive = index === activeLessonIndex;
              const isDone = completedIds.includes(lesson.id);
              return (
                <button
                  key={lesson.id}
                  onClick={() => setActiveLessonIndex(index)}
                  className={`w-full text-left p-3 rounded-lg flex items-start gap-3 transition ${
                    isActive ? 'bg-indigo-600/20 border border-indigo-500/40' : 'hover:bg-slate-800'
                  }`}
                >
                  {isDone ? (
                    <CheckCircle className="w-4 h-4 text-emerald-400 shrink-0 mt-0.5" />
                  ) : isActive ? (
                    <Play className="w-4 h-4 text-indigo-400 shrink-0 mt-0.5" />
                  ) : (
                    <Circle className="w-4 h-4 text-slate-500 shrink-0 mt-0.5" />
                  )}
                  <div>
                    <p className="text-sm font-medium leading-snug">{lesson.title}</p>
                    <span className="text-xs text-slate-400">{lesson.duration}</span>
                  </div>
                </button>
              );
            })}
          </div>
        </aside>
      </div>
    </div>
  );
}
