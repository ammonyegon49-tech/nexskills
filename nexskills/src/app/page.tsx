import Link from 'next/link';
import { Clock, BarChart, ArrowRight, CheckCircle } from 'lucide-react';
import Navbar from '@/components/Navbar';
import { courses } from '@/data/mockCourses';

export default function HomePage() {
  return (
    <div className="min-h-screen bg-slate-50 text-slate-900">
      <Navbar />

      <header className="bg-white border-b border-slate-200">
        <div className="max-w-6xl mx-auto px-4 py-20 text-center">
          <span className="inline-block bg-indigo-50 text-indigo-700 text-xs font-semibold px-3 py-1 rounded-full mb-4">
            Practical, Self-Paced Short Courses
          </span>
          <h1 className="text-4xl md:text-6xl font-extrabold tracking-tight text-slate-900 mb-6">
            Master Job-Ready Skills in <span className="text-indigo-600">Hours, Not Years.</span>
          </h1>
          <p className="text-lg text-slate-600 max-w-2xl mx-auto mb-8">
            Bite-sized, hands-on video courses taught by industry practitioners. Learn at your own pace and earn verified certificates.
          </p>
          <div className="flex flex-wrap justify-center gap-4">
            <Link
              href="#featured-courses"
              className="bg-indigo-600 text-white px-6 py-3 rounded-lg font-semibold hover:bg-indigo-700 transition inline-flex items-center gap-2"
            >
              Browse Short Courses <ArrowRight className="w-4 h-4" />
            </Link>
          </div>
          <div className="mt-10 flex flex-wrap justify-center gap-6 text-sm text-slate-500">
            <span className="flex items-center gap-1.5"><CheckCircle className="w-4 h-4 text-emerald-500" /> Lifetime Access</span>
            <span className="flex items-center gap-1.5"><CheckCircle className="w-4 h-4 text-emerald-500" /> Mobile Friendly</span>
            <span className="flex items-center gap-1.5"><CheckCircle className="w-4 h-4 text-emerald-500" /> Completion Certificate</span>
          </div>
        </div>
      </header>

      <main id="featured-courses" className="max-w-6xl mx-auto px-4 py-16">
        <h2 className="text-2xl font-bold mb-8">Popular Short Courses</h2>

        <div className="grid md:grid-cols-3 gap-6">
          {courses.map((course) => (
            <div
              key={course.id}
              className="bg-white border border-slate-200 rounded-xl overflow-hidden shadow-sm hover:shadow-md transition flex flex-col justify-between"
            >
              <div className="p-6">
                <span className="text-xs font-semibold uppercase tracking-wider text-indigo-600">
                  {course.category}
                </span>
                <h3 className="text-xl font-bold mt-2 mb-2">{course.title}</h3>
                <p className="text-slate-600 text-sm mb-4">{course.tagline}</p>

                <div className="flex items-center gap-4 text-xs text-slate-500 border-t border-slate-100 pt-4">
                  <span className="flex items-center gap-1">
                    <Clock className="w-3.5 h-3.5" /> {course.duration}
                  </span>
                  <span className="flex items-center gap-1">
                    <BarChart className="w-3.5 h-3.5" /> {course.level}
                  </span>
                </div>
              </div>

              <div className="px-6 py-4 bg-slate-50 border-t border-slate-200 flex items-center justify-between">
                <span className="font-bold text-lg">KES {course.priceKES.toLocaleString()}</span>
                <Link
                  href={`/courses/${course.slug}`}
                  className="text-sm font-semibold text-indigo-600 hover:text-indigo-800"
                >
                  View Syllabus →
                </Link>
              </div>
            </div>
          ))}
        </div>
      </main>
    </div>
  );
}
