import { describe, it, expect } from "vitest";
import { replyAddress, replyMailto } from "../../../supabase/functions/_shared/contact-reply";

describe("replyAddress", () => {
  it("accepts a normal address and trims it", () => {
    expect(replyAddress("  jo.citizen+lmg@example.com.au ")).toBe("jo.citizen+lmg@example.com.au");
  });

  it.each(["", "jo", "jo@example", "a@x.com, b@y.com", "a@x.com\r\nBcc: b@y.com", "Jo <jo@x.com>", null, undefined])(
    "rejects %j",
    (bad) => {
      expect(replyAddress(bad)).toBeUndefined();
    },
  );
});

describe("replyMailto", () => {
  it("fills in the address and subject", () => {
    expect(replyMailto("jo@example.com", "Order help")).toBe("mailto:jo@example.com?subject=Re%3A%20Order%20help");
  });

  it("can't be used to add recipients or headers", () => {
    const link = replyMailto("a@x.com?bcc=evil@y.com", "Hi&body=click here");
    expect(link.match(/\?/g)).toHaveLength(1);
    expect(link).not.toContain("&");
    expect(link).not.toContain("bcc=");
  });
});
