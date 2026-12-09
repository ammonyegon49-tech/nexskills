import Link from 'next/link';
import Navbar from '@/components/Navbar';

type UnavailableGateProps = {
  title: string;
  description: string;
};

export default function UnavailableGate({ title, description }: UnavailableGateProps) {
  return (
    <div className="min-h-screen bg-slate-50 text-slate-900">
      <Navbar />
      <main className="max-w-2xl mx-auto px-4 py-16">
        <section
          role="status"
          aria-live="polite"
          className="bg-white border border-amber-300 rounded-2xl p-8 sm:p-10 shadow-sm"
        >
          <p className="text-xs font-bold uppercase tracking-wider text-amber-800 mb-3">
            Temporarily unavailable
          </p>
          <h1 className="text-2xl sm:text-3xl font-extrabold mb-3">{title}</h1>
          <p className="text-slate-700 leading-relaxed">{description}</p>
          <p className="text-sm text-slate-600 mt-4">
            This page does not accept account details or start payments. Course access is unavailable.
          </p>
          <Link
            href="/courses"
            className="inline-block mt-7 bg-indigo-600 text-white px-5 py-2.5 rounded-lg text-sm font-semibold hover:bg-indigo-700"
          >
            Browse the public course catalog
          </Link>
        </section>
      </main>
    </div>
  );
}
