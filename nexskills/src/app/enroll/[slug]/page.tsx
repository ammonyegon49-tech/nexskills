import UnavailableGate from '@/components/UnavailableGate';

export default function EnrollPage() {
  return (
    <UnavailableGate
      title="Enrollment and checkout are temporarily unavailable"
      description="A trusted payment provider and server-side payment verification are not connected. No M-Pesa prompt or card transaction will be started, and a browser action cannot unlock a course."
    />
  );
}
