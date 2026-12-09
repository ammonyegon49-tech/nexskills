import UnavailableGate from '@/components/UnavailableGate';

export default function DashboardPage() {
  return (
    <UnavailableGate
      title="Your course dashboard is temporarily unavailable"
      description="Course enrollment and completion must be verified by a trusted server before private account or course data can be shown. The browser-only access records previously used here are not accepted."
    />
  );
}
