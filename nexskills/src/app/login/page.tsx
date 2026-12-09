import UnavailableGate from '@/components/UnavailableGate';

export default function LoginPage() {
  return (
    <UnavailableGate
      title="Sign-in is temporarily unavailable"
      description="Secure server-side sign-in is not ready. This page does not request or compare credentials, or create a local browser session. Please try again after a trusted authentication service is in place."
    />
  );
}
