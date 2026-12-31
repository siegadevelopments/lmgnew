// Replying to contact form messages. The sender's name, email and subject are untrusted input.
// Pure logic, no imports: used by notify-admin and the admin Messages tab.

/** The sender's address if it is a single well-formed one, else undefined. */
export function replyAddress(email: unknown): string | undefined {
  const value = String(email ?? "").trim();
  return /^[^\s@,;<>]+@[^\s@,;<>]+\.[^\s@,;<>]+$/.test(value) ? value : undefined;
}

/** A mailto: link for the Reply button. Encoded so the input can't add recipients or headers. */
export function replyMailto(email: string, subject: string): string {
  const to = encodeURIComponent(email.trim()).replace(/%40/g, "@");
  return `mailto:${to}?subject=${encodeURIComponent(`Re: ${subject}`)}`;
}
