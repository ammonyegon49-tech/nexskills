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
