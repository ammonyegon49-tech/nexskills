import Link from 'next/link';
import { notFound } from 'next/navigation';
import { CheckCircle2, PlayCircle, Lock, Clock, Award, BarChart } from 'lucide-react';
import Navbar from '@/components/Navbar';
import { courses } from '@/data/mockCourses';

export default async function CourseDetailPage({ params }: { params: Promise<{ slug: string }> }) {
  const { slug } = await params;
  const course = courses.find((c) => c.slug === slug);

  if (!course) return notFound();

  return (
    <div className="min-h-screen bg-slate-50 text-slate-900">
      <Navbar />

      <div className="bg-slate-900 text-white py-14">
        <div className="max-w-5xl mx-auto px-4 grid md:grid-cols-3 gap-8 items-center">
          <div className="md:col-span-2">
            <span className="text-indigo-400 text-xs font-bold uppercase tracking-wider">
              {course.category}
            </span>
            <h1 className="text-3xl md:text-4xl font-extrabold mt-2 mb-4">{course.title}</h1>
            <p className="text-slate-300 text-base mb-6">{course.description}</p>
            <div className="flex flex-wrap gap-5 text-sm text-slate-300">
              <span className="flex items-center gap-1.5"><BarChart className="w-4 h-4 text-indigo-400" /> {course.level}</span>
              <span className="flex items-center gap-1.5"><Clock className="w-4 h-4 text-indigo-400" /> {course.duration}</span>
              <span className="flex items-center gap-1.5"><Award className="w-4 h-4 text-indigo-400" /> Certificate Included</span>
            </div>
          </div>

          <div className="bg-white text-slate-900 p-6 rounded-xl shadow-lg">
            <div className="text-3xl font-extrabold mb-1">KES {course.priceKES.toLocaleString()}</div>
            <p className="text-xs text-slate-500 mb-6">One-time payment • Full lifetime access</p>
            <Link
              href={`/enroll/${course.slug}`}
              className="block w-full text-center bg-indigo-600 text-white font-semibold py-3 rounded-lg hover:bg-indigo-700 transition mb-3"
            >
              Enroll Now
            </Link>
            <Link
              href={`/learn/${course.slug}`}
              className="block w-full text-center border border-slate-300 text-slate-700 text-xs font-semibold py-2 rounded-lg hover:bg-slate-50 transition"
            >
              Preview Classroom
            </Link>
          </div>
        </div>
      </div>

      <main className="max-w-5xl mx-auto px-4 py-12 grid md:grid-cols-3 gap-8">
        <div className="md:col-span-2 space-y-8">
          <section className="bg-white p-6 rounded-xl border border-slate-200">
            <h2 className="text-xl font-bold mb-4">What You Will Learn</h2>
            <ul className="space-y-3">
              {course.outcomes.map((item, idx) => (
                <li key={idx} className="flex items-start gap-2.5 text-sm text-slate-700">
                  <CheckCircle2 className="w-5 h-5 text-emerald-500 shrink-0" />
                  <span>{item}</span>
                </li>
              ))}
            </ul>
          </section>

          <section className="bg-white p-6 rounded-xl border border-slate-200">
            <h2 className="text-xl font-bold mb-4">Course Curriculum</h2>
            <div className="divide-y divide-slate-100">
              {course.lessons.map((lesson) => (
                <div key={lesson.id} className="py-3.5 flex items-center justify-between">
                  <div className="flex items-center gap-3">
                    {lesson.isFreePreview ? (
                      <PlayCircle className="w-5 h-5 text-indigo-600" />
                    ) : (
                      <Lock className="w-5 h-5 text-slate-400" />
                    )}
                    <div>
                      <p className="text-sm font-medium">{lesson.title}</p>
                      <span className="text-xs text-slate-500">{lesson.duration}</span>
                    </div>
                  </div>
                  {lesson.isFreePreview && (
                    <Link
                      href={`/learn/${course.slug}`}
                      className="text-xs font-semibold text-indigo-600 bg-indigo-50 px-2.5 py-1 rounded"
                    >
                      Free Preview
                    </Link>
                  )}
                </div>
              ))}
            </div>
          </section>
        </div>
      </main>
    </div>
  );
}
