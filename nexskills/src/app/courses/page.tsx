'use client';

import { useState } from 'react';
import Link from 'next/link';
import { Clock, BarChart, Search } from 'lucide-react';
import Navbar from '@/components/Navbar';
import { courses } from '@/data/mockCourses';

export default function CoursesCatalogPage() {
  const [query, setQuery] = useState('');
  const [selectedCategory, setSelectedCategory] = useState('All');

  const categories = ['All', ...Array.from(new Set(courses.map((c) => c.category)))];

  const filtered = courses.filter((course) => {
    const matchesCategory = selectedCategory === 'All' || course.category === selectedCategory;
    const matchesQuery =
      course.title.toLowerCase().includes(query.toLowerCase()) ||
      course.tagline.toLowerCase().includes(query.toLowerCase());
    return matchesCategory && matchesQuery;
  });

  return (
    <div className="min-h-screen bg-slate-50 text-slate-900">
      <Navbar />

      <main className="max-w-6xl mx-auto px-4 py-12">
        <h1 className="text-3xl font-extrabold mb-2">NexSkills Course Catalog</h1>
        <p className="text-slate-600 mb-8">Search by topic or filter by category to find your next short course.</p>

        <div className="flex flex-col md:flex-row gap-4 mb-8">
          <div className="relative flex-1">
            <Search className="w-4 h-4 text-slate-400 absolute left-3.5 top-3.5" />
            <input
              type="text"
              value={query}
              onChange={(e) => setQuery(e.target.value)}
              placeholder="Search courses (e.g., Next.js, SQL, Ads)..."
              className="w-full pl-10 pr-4 py-2.5 bg-white border border-slate-300 rounded-lg text-sm focus:outline-none focus:border-indigo-600"
            />
          </div>

          <div className="flex flex-wrap gap-2">
            {categories.map((cat) => (
              <button
                key={cat}
                onClick={() => setSelectedCategory(cat)}
                className={`px-4 py-2 rounded-lg text-sm font-medium transition ${
                  selectedCategory === cat
                    ? 'bg-indigo-600 text-white'
                    : 'bg-white border border-slate-300 text-slate-700 hover:bg-slate-100'
                }`}
              >
                {cat}
              </button>
            ))}
          </div>
        </div>

        {filtered.length === 0 ? (
          <div className="bg-white border border-slate-200 rounded-xl p-10 text-center text-slate-500">
            No courses match your search.
          </div>
        ) : (
          <div className="grid md:grid-cols-3 gap-6">
            {filtered.map((course) => (
              <div
                key={course.id}
                className="bg-white border border-slate-200 rounded-xl overflow-hidden shadow-sm flex flex-col justify-between"
              >
                <div className="p-6">
                  <span className="text-xs font-semibold uppercase tracking-wider text-indigo-600">
                    {course.category}
                  </span>
                  <h2 className="text-xl font-bold mt-2 mb-2">{course.title}</h2>
                  <p className="text-slate-600 text-sm mb-4">{course.tagline}</p>
                  <div className="flex items-center gap-4 text-xs text-slate-500 border-t border-slate-100 pt-4">
                    <span className="flex items-center gap-1"><Clock className="w-3.5 h-3.5" /> {course.duration}</span>
                    <span className="flex items-center gap-1"><BarChart className="w-3.5 h-3.5" /> {course.level}</span>
                  </div>
                </div>
                <div className="px-6 py-4 bg-slate-50 border-t border-slate-200 flex items-center justify-between">
                  <span className="font-bold text-lg">KES {course.priceKES.toLocaleString()}</span>
                  <Link href={`/courses/${course.slug}`} className="text-sm font-semibold text-indigo-600 hover:underline">
                    View Syllabus →
                  </Link>
                </div>
              </div>
            ))}
          </div>
        )}
      </main>
    </div>
  );
}
