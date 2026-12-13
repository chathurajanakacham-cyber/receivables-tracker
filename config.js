// ===== Receivables tracker settings =====
// 1) Connection to your Supabase database (do not change unless you move to a new project).
//    Only the PUBLISHABLE key goes here - never the secret key.
// 2) Company details printed on every PI and commercial invoice (CI).
//    You can edit the text between the quote marks on GitHub. Keep the quote marks and commas.

window.APP_CONFIG = {
  SUPABASE_URL: "https://yuamzaltbmroerqbymqs.supabase.co",
  SUPABASE_ANON_KEY: "sb_publishable_OPZXpZEhnxkN1FlrI1X5DA_8e-e4JlC",

  COMPANY: {
    // SHIPPER block on PI and CI (each \n starts a new line)
    shipper: "NATURUB ACCESSORIES EGYPT (PVT) LTD\nPUBLIC FREE ZONE\nISMAILIA",

    // Bank details for payment
    bank: [
      ["Company Name",     "Naturub Accessories Egypt (Pvt) Ltd."],
      ["Company Address",  "Public Free Zone, Ismaila, Egypt"],
      ["Bank Name",        "QNB Alahli Bank S.A.E."],
      ["Bank Address",     "Ismailia el Canal Branch"],
      ["Account No / USD", "2031270323296"],
      ["SWIFT Code",       "QNBAEGCX"]
    ],

    // Terms line printed under the bank details
    terms: "TERMS & CONDITIONS : ALL BANK CHARGERS IS ON APPLICANT'S ACCOUNT",

    // Name printed above the stamp
    signName: "Naturub Accessories Egypt",

    // Start of the suggested invoice number: NAE26-0001
    invPrefix: "NAE"
  },

  // Marketing executive commission: [up to this many days, rate %].
  // Days = invoice date to the day Finance accepts the payment. null = everything above. A minus rate is a penalty.
  COMMISSION: [
    [30, 1.7],
    [60, 1.4],
    [90, 1.1],
    [105, 0.9],
    [130, 0.5],
    [null, -0.5]
  ]
};
