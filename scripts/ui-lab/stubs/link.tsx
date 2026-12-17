import type { AnchorHTMLAttributes, ReactNode } from "react";
export default function Link({ href, children, ...rest }: AnchorHTMLAttributes<HTMLAnchorElement> & { href: string; children?: ReactNode; prefetch?: boolean }) {
  const { prefetch: _p, ...a } = rest as Record<string, unknown>;
  void _p;
  return <a href={href} {...(a as AnchorHTMLAttributes<HTMLAnchorElement>)}>{children}</a>;
}
