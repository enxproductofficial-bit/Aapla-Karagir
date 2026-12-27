import type { Metadata } from "next";
import { Noto_Sans, Noto_Sans_Devanagari } from "next/font/google";
import "./globals.css";

const notoSans = Noto_Sans({
  subsets: ["latin"],
  weight: ["400", "500", "600", "700"],
  variable: "--font-noto-sans",
});

const notoDevanagari = Noto_Sans_Devanagari({
  subsets: ["devanagari"],
  weight: ["400", "500", "600", "700"],
  variable: "--font-noto-devanagari",
});

export const metadata: Metadata = {
  title: "Aapla Karagir | आपला कारागीर — Local Skilled-Worker Directory",
  description:
    "Find trusted electricians, plumbers, carpenters, painters, mechanics and local skilled workers across Maharashtra.",
};

export default function RootLayout({
  children,
}: {
  children: React.ReactNode;
}) {
  return (
    <html lang="mr" className={`${notoSans.variable} ${notoDevanagari.variable}`}>
      <body className="font-sans bg-ak-bg text-ak-text min-h-screen">
        {children}
      </body>
    </html>
  );
}
