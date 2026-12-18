export default function YearEndNotice({ today }: { today: string }) {
  if (today < "2026-12-19" || today >= "2027-01-11") return null;

  return <section className="fis-container year-end-notice" role="status" aria-label="Year-end league break">
    <h2>YEAR-END BREAK</h2>
    <p>{today <= "2026-12-23"
      ? "This is our last week of league fixtures for the year."
      : "League fixtures have finished for the year."} <strong>We return on Monday 11 January 2027</strong>, with Wednesday games resuming on 13 January.</p>
    <p>Thank you for a great year, and have a happy New Year!</p>
  </section>;
}
