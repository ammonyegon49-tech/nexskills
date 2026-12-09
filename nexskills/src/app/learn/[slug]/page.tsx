import UnavailableGate from '@/components/UnavailableGate';

export default function ClassroomPage() {
  return (
    <UnavailableGate
      title="Course lessons are temporarily unavailable"
      description="Lesson access and progress are unavailable while secure authentication and enrollment checks are being prepared. Syllabus information remains public."
    />
  );
}
