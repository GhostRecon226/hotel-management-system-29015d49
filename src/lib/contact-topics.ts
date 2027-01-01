// What a visitor can pick on the public contact form, and the three cards that explain the choices. [PLT-032]
// No reply time is promised: none is approved.
export const CONTACT_TOPICS = [
  "I want to try Zikora at my hotel",
  "I want a demo or a call",
  "I have a question about features or pricing",
  "I have a question about security or my data",
  "I already use Zikora and need help",
  "Something else",
] as const;

export type ContactCard = { title: string; text: string; topics: readonly (typeof CONTACT_TOPICS)[number][] };

export const CONTACT_CARDS: readonly ContactCard[] = [
  {
    title: "Try or see Zikora",
    text: "Start 60 days free, or ask for a demo or a call. Tell us about your hotel and how many rooms it has.",
    topics: ["I want to try Zikora at my hotel", "I want a demo or a call"],
  },
  {
    title: "Ask a question",
    text: "Features, pricing, security or how your data is kept. Tell us what worries you. We will answer in plain words.",
    topics: ["I have a question about features or pricing", "I have a question about security or my data"],
  },
  {
    title: "Get help",
    text: "Already using Zikora? Include your hotel name and a short description of the issue, so the team can route it.",
    topics: ["I already use Zikora and need help", "Something else"],
  },
];

/** The email subject: the topic the visitor chose, so the team can sort the mail. Falls back to the form's own subject. */
export function enquirySubject(base: string, topic?: string): string {
  const t = (topic ?? "").trim();
  return t || base;
}
