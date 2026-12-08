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
              Complete Enrollment — KES {course.priceKES.toLocaleString()}
            </button>
          </form>

          {statusMessage && (
            <p className="mt-4 text-sm font-medium text-emerald-700 bg-emerald-50 p-3 rounded-lg">
              {statusMessage}
            </p>
          )}

          <p className="mt-6 text-xs text-slate-400 flex items-center gap-1.5">
            <ShieldCheck className="w-4 h-4 text-emerald-600" />
            Demo checkout unlocks the course locally; connect Paystack, Flutterwave, or Daraja API for live payments.
          </p>
        </div>
      </main>
    </div>
  );
}
EOF

# 4. Create Student Dashboard & Certificate Modal/View (/dashboard)
cat << 'EOF' > src/app/dashboard/page.tsx
'use client';

import { useEffect, useState } from 'react';
import Link from 'next/link';
import { Award, PlayCircle } from 'lucide-react';
import Navbar from '@/components/Navbar';
import { courses } from '@/data/mockCourses';

export default function DashboardPage() {
  const [enrolledSlugs, setEnrolledSlugs] = useState<string[]>([]);
  const [progressMap, setProgressMap] = useState<Record<string, string[]>>({});
  const [studentName, setStudentName] = useState('NexSkills Student');
  const [certCourseTitle, setCertCourseTitle] = useState<string | null>(null);

  useEffect(() => {
    setEnrolledSlugs(JSON.parse(localStorage.getItem('nexskills_enrolled') || '[]'));
    setProgressMap(JSON.parse(localStorage.getItem('nexskills_progress') || '{}'));
    const savedName = localStorage.getItem('nexskills_student_name');
    if (savedName) setStudentName(savedName);
  }, []);

  const enrolledCourses = courses.filter((c) => enrolledSlugs.includes(c.slug));

  return (
    <div className="min-h-screen bg-slate-50 text-slate-900">
      <Navbar />

      <main className="max-w-5xl mx-auto px-4 py-12">
        <div className="flex flex-wrap items-center justify-between gap-4 mb-8">
          <div>
            <h1 className="text-3xl font-extrabold">My Learning Dashboard</h1>
            <p className="text-slate-600 text-sm mt-1">Welcome back, {studentName}.</p>
          </div>
          <Link href="/courses" className="text-sm font-semibold text-indigo-600 hover:underline">
            + Browse More Courses
          </Link>
        </div>

        {enrolledCourses.length === 0 ? (
          <div className="bg-white border border-slate-200 rounded-xl p-10 text-center">
            <p className="text-slate-600 mb-4">You haven&apos;t enrolled in any short courses yet.</p>
            <Link
              href="/courses"
              className="inline-block bg-indigo-600 text-white px-5 py-2.5 rounded-lg text-sm font-semibold hover:bg-indigo-700"
            >
              Explore Short Courses
            </Link>
          </div>
        ) : (
          <div className="grid md:grid-cols-2 gap-6">
            {enrolledCourses.map((course) => {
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

        {certCourseTitle && (
          <div className="mt-10 bg-white border-2 border-indigo-600 rounded-2xl p-8 text-center shadow-md">
            <p className="text-xs font-bold uppercase tracking-widest text-indigo-600 mb-2">
              NexSkills Certificate of Completion
            </p>
            <h3 className="text-2xl font-extrabold mb-2">{studentName}</h3>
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
EOF

# 5. Update Course Detail CTA to go to /enroll/[slug] and Classroom to persist progress
cat << 'EOF' > src/app/courses/[slug]/page.tsx
import Link from 'next/link';
import { notFound } from 'next/navigation';
import { CheckCircle2, PlayCircle, Lock, Clock, Award, User } from 'lucide-react';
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
              <span className="flex items-center gap-1.5"><User className="w-4 h-4 text-indigo-400" /> {course.instructor}</span>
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
EOF

cat << 'EOF' > src/app/learn/[slug]/page.tsx
'use client';

import { useState, useEffect, use } from 'react';
import Link from 'next/link';
import { CheckCircle, Circle, ArrowLeft, Play, Award } from 'lucide-react';
import { courses } from '@/data/mockCourses';

export default function ClassroomPage({ params }: { params: Promise<{ slug: string }> }) {
  const { slug } = use(params);
  const course = courses.find((c) => c.slug === slug) || courses[0];

  const [activeLessonIndex, setActiveLessonIndex] = useState(0);
  const [completedIds, setCompletedIds] = useState<string[]>([]);

  useEffect(() => {
    const savedMap: Record<string, string[]> = JSON.parse(
      localStorage.getItem('nexskills_progress') || '{}'
    );
    if (savedMap[course.slug]) {
      setCompletedIds(savedMap[course.slug]);
    }
  }, [course.slug]);

  const currentLesson = course.lessons[activeLessonIndex];
  const progressPercent = Math.round((completedIds.length / course.lessons.length) * 100);

  const toggleComplete = (lessonId: string) => {
    setCompletedIds((prev) => {
      const updated = prev.includes(lessonId)
        ? prev.filter((id) => id !== lessonId)
        : [...prev, lessonId];
      const savedMap: Record<string, string[]> = JSON.parse(
        localStorage.getItem('nexskills_progress') || '{}'
      );
      savedMap[course.slug] = updated;
      localStorage.setItem('nexskills_progress', JSON.stringify(savedMap));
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
EOF

cat << 'EOF' > src/data/mockCourses.ts
export interface Lesson {
  id: string;
  title: string;
  duration: string;
  isFreePreview: boolean;
  videoUrl: string;
  summary: string;
}

export interface Course {
  id: string;
  slug: string;
  title: string;
  tagline: string;
  description: string;
  category: string;
  duration: string;
  level: 'Beginner' | 'Intermediate' | 'Advanced';
  priceKES: number;
  outcomes: string[];
  lessons: Lesson[];
}

const SAMPLE_VIDEO_1 = 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4';
const SAMPLE_VIDEO_2 = 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4';
const SAMPLE_VIDEO_3 = 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4';

export const courses: Course[] = [
  {
    id: '1',
    slug: 'digital-literacy-computer-skills',
    title: 'Digital Literacy & Computer Skills',
    tagline: 'Build everyday confidence with computers, cloud tools, files, and safe online habits.',
    description: 'A practical beginner short course covering file organization, documents, spreadsheets, email, cloud storage, and staying safe online.',
    category: 'Foundations & Productivity',
    duration: '3 Hours',
    level: 'Beginner',
    priceKES: 1500,
    outcomes: [
      'Organize files, folders, and cloud backups cleanly',
      'Create clear documents, spreadsheets, and presentations',
      'Use email professionally and spot common online scams'
    ],
    lessons: [
      { id: 'dl-1', title: '1. Computer Basics, Files & Keyboard Shortcuts', duration: '45:00', isFreePreview: true, videoUrl: SAMPLE_VIDEO_1, summary: 'Navigate your operating system, manage files, and speed up everyday tasks.' },
      { id: 'dl-2', title: '2. Cloud Storage, Docs, Sheets & Email', duration: '1:15:00', isFreePreview: false, videoUrl: SAMPLE_VIDEO_2, summary: 'Collaborate on documents and spreadsheets and write clear emails.' },
      { id: 'dl-3', title: '3. Internet Safety, Passwords & Scam Awareness', duration: '1:00:00', isFreePreview: false, videoUrl: SAMPLE_VIDEO_3, summary: 'Protect accounts with strong passwords, 2FA, and safe browsing habits.' }
    ]
  },
  {
    id: '2',
    slug: 'digital-marketing-social-media-management',
    title: 'Digital Marketing & Social Media Management',
    tagline: 'Plan content calendars, grow engaged audiences, and run focused social campaigns.',
    description: 'Learn how to market products and services across social platforms with structured content, audience targeting, and basic campaign tracking.',
    category: 'Business & Marketing',
    duration: '3.5 Hours',
    level: 'Beginner',
    priceKES: 2000,
    outcomes: [
      'Build a consistent weekly social media content calendar',
      'Write hooks and captions tailored to your target audience',
      'Track engagement and basic paid campaign performance'
    ],
    lessons: [
      { id: 'dm-1', title: '1. Customer Personas, Funnels & Content Pillars', duration: '1:05:00', isFreePreview: true, videoUrl: SAMPLE_VIDEO_1, summary: 'Define who you are reaching and what posts move them to action.' },
      { id: 'dm-2', title: '2. Scheduling, Community Growth & Paid Boosts', duration: '1:15:00', isFreePreview: false, videoUrl: SAMPLE_VIDEO_2, summary: 'Batch content ahead of time and manage comments and inquiries.' },
      { id: 'dm-3', title: '3. Reading Analytics & Improving Results', duration: '50:00', isFreePreview: false, videoUrl: SAMPLE_VIDEO_3, summary: 'Review reach, clicks, and conversions to refine your next sprint.' }
    ]
  },
  {
    id: '3',
    slug: 'graphic-design-basic-design-tools',
    title: 'Graphic Design / Basic Design Tools',
    tagline: 'Design clean social graphics, flyers, slide decks, and brand visuals fast.',
    description: 'Master visual hierarchy, color, typography, and layout fundamentals using accessible design tools for everyday business and social media assets.',
    category: 'Creative & Design',
    duration: '3.5 Hours',
    level: 'Beginner',
    priceKES: 2000,
    outcomes: [
      'Apply layout spacing, typography pairing, and color contrast',
      'Design social media posts, posters, and presentation slides',
      'Export assets in the right formats and sizes for web or print'
    ],
    lessons: [
      { id: 'gd-1', title: '1. Layout, Color & Typography Fundamentals', duration: '1:00:00', isFreePreview: true, videoUrl: SAMPLE_VIDEO_1, summary: 'Avoid cluttered designs by mastering alignment, contrast, and hierarchy.' },
      { id: 'gd-2', title: '2. Designing Social Graphics & Marketing Assets', duration: '1:30:00', isFreePreview: false, videoUrl: SAMPLE_VIDEO_2, summary: 'Build reusable templates for announcements, promos, and carousels.' },
      { id: 'gd-3', title: '3. Exporting, Resizing & Brand Consistency', duration: '40:00', isFreePreview: false, videoUrl: SAMPLE_VIDEO_3, summary: 'Keep colors, fonts, and exports consistent across every channel.' }
    ]
  },
  {
    id: '4',
    slug: 'cybersecurity-ai-fundamentals',
    title: 'Cybersecurity & AI Fundamentals',
    tagline: 'Use AI tools effectively at work while protecting data, accounts, and privacy.',
    description: 'Understand practical AI workflows—prompting, summarizing, and drafting—alongside essential cybersecurity practices for individuals and teams.',
    category: 'Tech & Security',
    duration: '3.5 Hours',
    level: 'Beginner',
    priceKES: 2200,
    outcomes: [
      'Write clear prompts for research, drafting, and everyday workflows',
      'Avoid oversharing sensitive or confidential data in AI tools',
      'Harden accounts against phishing, malware, and credential theft'
    ],
    lessons: [
      { id: 'ca-1', title: '1. Practical AI Workflows & Prompting Basics', duration: '1:10:00', isFreePreview: true, videoUrl: SAMPLE_VIDEO_1, summary: 'Give clear context, constraints, and examples to get reliable AI outputs.' },
      { id: 'ca-2', title: '2. AI Limits, Fact-Checking & Data Privacy', duration: '55:00', isFreePreview: false, videoUrl: SAMPLE_VIDEO_2, summary: 'Verify outputs for accuracy and protect private business or personal data.' },
      { id: 'ca-3', title: '3. Everyday Cybersecurity & Phishing Defense', duration: '1:05:00', isFreePreview: false, videoUrl: SAMPLE_VIDEO_3, summary: 'Spot suspicious links and requests and secure your devices and accounts.' }
    ]
  },
  {
    id: '5',
    slug: 'data-analysis-excel-basic-data-skills',
    title: 'Data Analysis / Excel & Basic Data Skills',
    tagline: 'Clean spreadsheets, write essential formulas, and summarize data for decisions.',
    description: 'Turn raw tables and sales or operations logs into clean summaries using practical spreadsheet formulas, sorting, filtering, and pivot tables.',
    category: 'Data & Analytics',
    duration: '4.5 Hours',
    level: 'Intermediate',
    priceKES: 2800,
    outcomes: [
      'Clean raw spreadsheet data by fixing formats, blanks, and duplicates',
      'Use core formulas, logical checks, and lookups with confidence',
      'Summarize trends quickly with pivot tables and simple charts'
    ],
    lessons: [
      { id: 'da-1', title: '1. Cleaning Messy Data & Structuring Tables', duration: '1:15:00', isFreePreview: true, videoUrl: SAMPLE_VIDEO_1, summary: 'Prepare raw data so formulas and summaries do not break.' },
      { id: 'da-2', title: '2. Essential Formulas, Conditions & Lookups', duration: '1:45:00', isFreePreview: false, videoUrl: SAMPLE_VIDEO_2, summary: 'Calculate totals, rates, and matched records accurately.' },
      { id: 'da-3', title: '3. Pivot Tables & Clear Summary Reports', duration: '1:30:00', isFreePreview: false, videoUrl: SAMPLE_VIDEO_3, summary: 'Group metrics by category or time and present clear takeaways.' }
    ]
  },
  {
    id: '6',
    slug: 'project-management',
    title: 'Project Management',
    tagline: 'Scope tasks, set realistic timelines, track milestones, and deliver on time.',
    description: 'Learn a straightforward, practical approach to planning short projects, managing deliverables, coordinating teammates, and handling blockers.',
    category: 'Business & Operations',
    duration: '4 Hours',
    level: 'Intermediate',
    priceKES: 2500,
    outcomes: [
      'Break a project goal into clear deliverables, owners, and deadlines',
      'Spot scope creep and schedule risks early',
      'Run short status check-ins and wrap up projects cleanly'
    ],
    lessons: [
      { id: 'pm-1', title: '1. Project Scope, Goals & Task Breakdown', duration: '1:20:00', isFreePreview: true, videoUrl: SAMPLE_VIDEO_1, summary: 'Define what "done" looks like and map out concrete work items.' },
      { id: 'pm-2', title: '2. Timelines, Priorities & Risk Tracking', duration: '1:25:00', isFreePreview: false, videoUrl: SAMPLE_VIDEO_2, summary: 'Sequence dependencies, prioritize high-impact tasks, and handle delays.' },
      { id: 'pm-3', title: '3. Communication, Check-Ins & Handover', duration: '1:15:00', isFreePreview: false, videoUrl: SAMPLE_VIDEO_3, summary: 'Keep stakeholders aligned and document lessons learned at completion.' }
    ]
  },
  {
    id: '7',
    slug: 'modern-web-development',
    title: 'Modern Web Development',
    tagline: 'Build and deploy responsive websites using modern web tools and workflows.',
    description: 'A hands-on short course covering page structure, responsive styling, interactive components, and deploying a live website.',
    category: 'Software & Tech',
    duration: '4.5 Hours',
    level: 'Intermediate',
    priceKES: 3000,
    outcomes: [
      'Structure clean, accessible web pages and reusable UI components',
      'Build mobile-first responsive layouts across screen sizes',
      'Deploy a live web project and verify it in the browser'
    ],
    lessons: [
      { id: 'wd-1', title: '1. Web Foundations, Dev Setup & Page Structure', duration: '1:15:00', isFreePreview: true, videoUrl: SAMPLE_VIDEO_1, summary: 'Set up your editor and terminal and structure semantic pages.' },
      { id: 'wd-2', title: '2. Responsive Layouts & Interactive UI', duration: '1:50:00', isFreePreview: false, videoUrl: SAMPLE_VIDEO_2, summary: 'Style layouts for desktop and mobile and add interactive state.' },
      { id: 'wd-3', title: '3. Testing & Deploying Your Live Site', duration: '1:25:00', isFreePreview: false, videoUrl: SAMPLE_VIDEO_3, summary: 'Check for build or layout issues and publish your site online.' }
    ]
  }
];
EOF

grep -rn "instructor" src/ || echo "No instructor references found."
cat << 'EOF' > src/app/courses/[slug]/page.tsx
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
EOF

# Confirm no 'instructor' references remain
grep -rn "instructor" src/ || echo "Clean: no instructor references found."
npm run dev
mkdir -p src/app/register src/app/login
# 1. Update Navbar to show registration/login & My Courses
cat << 'EOF' > src/components/Navbar.tsx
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
EOF

# 2. Create Student Registration Page (/register) — creates account WITHOUT unlocking courses
cat << 'EOF' > src/app/register/page.tsx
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
EOF

# 3. Create Login Page (/login)
cat << 'EOF' > src/app/login/page.tsx
'use client';

import { useState } from 'react';
import Link from 'next/link';
import { useRouter } from 'next/navigation';
import Navbar from '@/components/Navbar';

export default function LoginPage() {
  const router = useRouter();
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [error, setError] = useState('');

  const handleLogin = (e: React.FormEvent) => {
    e.preventDefault();
    const raw = localStorage.getItem('nexskills_student');
    if (!raw) {
      setError('No account found. Please register first.');
      return;
    }

    const saved = JSON.parse(raw);
    if (saved.email === email.trim().toLowerCase() && saved.password === password) {
      localStorage.setItem('nexskills_student_name', saved.name);
      router.push('/courses');
    } else {
      setError('Invalid email or password.');
    }
  };

  return (
    <div className="min-h-screen bg-slate-50 text-slate-900">
      <Navbar />

      <main className="max-w-md mx-auto px-4 py-14">
        <div className="bg-white border border-slate-200 rounded-2xl p-8 shadow-sm">
          <h1 className="text-2xl font-extrabold mb-1">Log In to NexSkills</h1>
          <p className="text-sm text-slate-600 mb-6">Access paid courses after signing in.</p>

          <form onSubmit={handleLogin} className="space-y-4">
            <div>
              <label className="block text-sm font-medium mb-1">Email Address</label>
              <input
                type="email"
                required
                value={email}
                onChange={(e) => setEmail(e.target.value)}
                className="w-full px-3.5 py-2 border border-slate-300 rounded-lg text-sm"
              />
            </div>

            <div>
              <label className="block text-sm font-medium mb-1">Password</label>
              <input
                type="password"
                required
                value={password}
                onChange={(e) => setPassword(e.target.value)}
                className="w-full px-3.5 py-2 border border-slate-300 rounded-lg text-sm"
              />
            </div>

            <button
              type="submit"
              className="w-full bg-indigo-600 text-white font-semibold py-2.5 rounded-lg hover:bg-indigo-700 transition"
            >
              Log In
            </button>
          </form>

          {error && (
            <p className="mt-4 text-xs font-medium text-red-700 bg-red-50 p-3 rounded-lg">{error}</p>
          )}

          <p className="mt-6 text-xs text-slate-500 text-center">
            Need an account?{' '}
            <Link href="/register" className="text-indigo-600 font-semibold hover:underline">
              Register here
            </Link>
          </p>
        </div>
      </main>
    </div>
  );
}
EOF

# 4. Require registration before checkout (/enroll/[slug]) so payment ties to an account
cat << 'EOF' > src/app/enroll/[slug]/page.tsx
'use client';

import { useState, useEffect, use } from 'react';
import Link from 'next/link';
import { useRouter } from 'next/navigation';
import { ShieldCheck, Smartphone, Lock } from 'lucide-react';
import Navbar from '@/components/Navbar';
import { courses } from '@/data/mockCourses';

export default function EnrollPage({ params }: { params: Promise<{ slug: string }> }) {
  const { slug } = use(params);
  const router = useRouter();
  const course = courses.find((c) => c.slug === slug) || courses[0];

  const [isLoggedIn, setIsLoggedIn] = useState(false);
  const [studentName, setStudentName] = useState('');
  const [phone, setPhone] = useState('');
  const [method, setMethod] = useState<'mpesa' | 'card'>('mpesa');
  const [statusMessage, setStatusMessage] = useState('');

  useEffect(() => {
    const raw = localStorage.getItem('nexskills_student');
    if (raw) {
      const parsed = JSON.parse(raw);
      setIsLoggedIn(true);
      setStudentName(parsed.name || '');
    }
  }, []);

  const handleEnroll = (e: React.FormEvent) => {
    e.preventDefault();
    if (!isLoggedIn) return;

    setStatusMessage(
      method === 'mpesa'
        ? `STK Push prompt sent to ${phone || 'your phone'}. Unlocking your course...`
        : 'Processing card checkout. Unlocking your course...'
    );

    const existingPaid: string[] = JSON.parse(localStorage.getItem('nexskills_paid_courses') || '[]');
    if (!existingPaid.includes(course.slug)) {
      localStorage.setItem('nexskills_paid_courses', JSON.stringify([...existingPaid, course.slug]));
    }
    if (studentName.trim()) {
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
            Total due: <strong className="text-slate-900">KES {course.priceKES.toLocaleString()}</strong> • Unlocks after payment
          </p>

          {!isLoggedIn ? (
            <div className="bg-amber-50 border border-amber-200 rounded-xl p-6 text-center">
              <Lock className="w-6 h-6 text-amber-700 mx-auto mb-2" />
              <h2 className="font-bold text-slate-900 mb-1">Register or Log In First</h2>
              <p className="text-xs text-slate-600 mb-4">
                Create a free account first, then complete payment to unlock this course.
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
                Pay & Unlock Course — KES {course.priceKES.toLocaleString()}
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
            Courses remain locked until payment is completed.
          </p>
        </div>
      </main>
    </div>
  );
}
EOF

# 5. Lock Dashboard (/dashboard) unless logged in AND has at least one paid course
cat << 'EOF' > src/app/dashboard/page.tsx
'use client';

import { useEffect, useState } from 'react';
import Link from 'next/link';
import { Award, PlayCircle, Lock } from 'lucide-react';
import Navbar from '@/components/Navbar';
import { courses } from '@/data/mockCourses';

export default function DashboardPage() {
  const [isLoggedIn, setIsLoggedIn] = useState(false);
  const [paidSlugs, setPaidSlugs] = useState<string[]>([]);
  const [progressMap, setProgressMap] = useState<Record<string, string[]>>({});
  const [studentName, setStudentName] = useState('NexSkills Student');
  const [certCourseTitle, setCertCourseTitle] = useState<string | null>(null);

  useEffect(() => {
    const rawStudent = localStorage.getItem('nexskills_student');
    setIsLoggedIn(Boolean(rawStudent));
    if (rawStudent) {
      const parsed = JSON.parse(rawStudent);
      if (parsed.name) setStudentName(parsed.name);
    }

    setPaidSlugs(JSON.parse(localStorage.getItem('nexskills_paid_courses') || '[]'));
    setProgressMap(JSON.parse(localStorage.getItem('nexskills_progress') || '{}'));
  }, []);

  const unlockedCourses = courses.filter((c) => paidSlugs.includes(c.slug));

  return (
    <div className="min-h-screen bg-slate-50 text-slate-900">
      <Navbar />

      <main className="max-w-5xl mx-auto px-4 py-12">
        <div className="flex flex-wrap items-center justify-between gap-4 mb-8">
          <div>
            <h1 className="text-3xl font-extrabold">My Learning Dashboard</h1>
            <p className="text-slate-600 text-sm mt-1">
              {isLoggedIn ? `Signed in as ${studentName}` : 'Account required to view unlocked courses.'}
            </p>
          </div>
          <Link href="/courses" className="text-sm font-semibold text-indigo-600 hover:underline">
            + Browse Courses
          </Link>
        </div>

        {!isLoggedIn ? (
          <div className="bg-white border border-slate-200 rounded-xl p-10 text-center">
            <Lock className="w-7 h-7 text-slate-400 mx-auto mb-3" />
            <h2 className="text-lg font-bold mb-1">Sign In Required</h2>
            <p className="text-slate-600 text-sm mb-5">
              Register or log in, then complete course payment to access your dashboard.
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
              Your account is active, but courses stay locked until you complete payment.
            </p>
            <Link
              href="/courses"
              className="inline-block bg-indigo-600 text-white px-5 py-2.5 rounded-lg text-sm font-semibold hover:bg-indigo-700"
            >
              Choose a Course to Pay & Unlock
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

        {certCourseTitle && (
          <div className="mt-10 bg-white border-2 border-indigo-600 rounded-2xl p-8 text-center shadow-md">
            <p className="text-xs font-bold uppercase tracking-widest text-indigo-600 mb-2">
              NexSkills Certificate of Completion
            </p>
            <h3 className="text-2xl font-extrabold mb-2">{studentName}</h3>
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
EOF

# 6. Lock Classroom (/learn/[slug]) unless logged in AND paid for this specific course
cat << 'EOF' > src/app/learn/[slug]/page.tsx
'use client';

import { useState, useEffect, use } from 'react';
import Link from 'next/link';
import { CheckCircle, Circle, ArrowLeft, Play, Award, Lock } from 'lucide-react';
import { courses } from '@/data/mockCourses';

export default function ClassroomPage({ params }: { params: Promise<{ slug: string }> }) {
  const { slug } = use(params);
  const course = courses.find((c) => c.slug === slug) || courses[0];

  const [hasAccess, setHasAccess] = useState<boolean | null>(null);
  const [activeLessonIndex, setActiveLessonIndex] = useState(0);
  const [completedIds, setCompletedIds] = useState<string[]>([]);

  useEffect(() => {
    const rawStudent = localStorage.getItem('nexskills_student');
    const paidSlugs: string[] = JSON.parse(localStorage.getItem('nexskills_paid_courses') || '[]');
    setHasAccess(Boolean(rawStudent) && paidSlugs.includes(course.slug));

    const savedMap: Record<string, string[]> = JSON.parse(
      localStorage.getItem('nexskills_progress') || '{}'
    );
    if (savedMap[course.slug]) {
      setCompletedIds(savedMap[course.slug]);
    }
  }, [course.slug]);

  if (hasAccess === null) {
    return <div className="min-h-screen bg-slate-950 text-slate-400 p-8">Checking access...</div>;
  }

  if (!hasAccess) {
    return (
      <div className="min-h-screen bg-slate-950 text-white flex items-center justify-center p-4">
        <div className="max-w-md w-full bg-slate-900 border border-slate-800 rounded-2xl p-8 text-center">
          <Lock className="w-8 h-8 text-amber-400 mx-auto mb-3" />
          <h1 className="text-xl font-bold mb-2">Course Locked Until Payment</h1>
          <p className="text-sm text-slate-400 mb-6">
            You can register an account, but videos and lessons for <strong>{course.title}</strong> stay locked until payment is completed.
          </p>
          <div className="flex flex-col sm:flex-row gap-3 justify-center">
            <Link
              href={`/enroll/${course.slug}`}
              className="bg-indigo-600 text-white text-sm font-semibold px-4 py-2.5 rounded-lg hover:bg-indigo-700"
            >
              Pay & Unlock (KES {course.priceKES.toLocaleString()})
            </Link>
            <Link
              href="/register"
              className="border border-slate-700 text-slate-200 text-sm font-semibold px-4 py-2.5 rounded-lg hover:bg-slate-800"
            >
              Register Account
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
    setCompletedIds((prev) => {
      const updated = prev.includes(lessonId)
        ? prev.filter((id) => id !== lessonId)
        : [...prev, lessonId];
      const savedMap: Record<string, string[]> = JSON.parse(
        localStorage.getItem('nexskills_progress') || '{}'
      );
      savedMap[course.slug] = updated;
      localStorage.setItem('nexskills_progress', JSON.stringify(savedMap));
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
EOF

# 1. Per-user paid course check on Classroom (/learn/[slug])
cat << 'EOF' > src/app/learn/[slug]/page.tsx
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
EOF

# 2. Save payment per user email on Checkout (/enroll/[slug])
cat << 'EOF' > src/app/enroll/[slug]/page.tsx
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
EOF

# 3. Show ONLY the logged-in user's paid courses on Dashboard (/dashboard)
cat << 'EOF' > src/app/dashboard/page.tsx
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
EOF

[200~git status -s~
python3 -c 'import secrets; print(secrets.token_urlsafe(24))'
curl -s -H "X-Admin-Key: YOUR_STRONG_ADMIN_KEY" "https://nextrade-y6ht.onrender.com/api/admin/users" | python3 -m json.tool
