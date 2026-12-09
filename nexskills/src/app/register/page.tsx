import UnavailableGate from '@/components/UnavailableGate';

export default function RegisterPage() {
  return (
    <UnavailableGate
      title="Registration is temporarily unavailable"
      description="Secure server-side account registration is not ready. This page does not accept or store passwords or personal details. Please try again after a trusted authentication service is in place."
    />
  );
}
