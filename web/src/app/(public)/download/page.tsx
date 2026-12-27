import { Smartphone, Download, QrCode, Wifi } from "lucide-react";

export default function DownloadPage() {
  return (
    <div className="max-w-4xl mx-auto px-4 py-10 space-y-8">
      <div>
        <h1 className="text-3xl font-bold text-ak-primary-dark">
          Download Aapla Karagir
        </h1>
        <p className="text-ak-text-secondary mt-2 text-lg">
          One lightweight Android app for both customers and skilled workers.
        </p>
      </div>

      <div className="ak-card p-6 md:p-8 grid md:grid-cols-2 gap-8 items-center">
        <div className="space-y-4">
          <div className="flex items-center gap-2 text-ak-primary font-semibold">
            <Smartphone className="w-5 h-5" />
            <span>Android 8.0+ · 2 GB RAM friendly</span>
          </div>
          <p className="text-ak-text-secondary">
            Categories are cached offline so the app stays usable on weak 3G/4G networks.
            iOS release follows after Phase 1 (MVP).
          </p>
          <button
            type="button"
            disabled
            className="ak-btn-accent w-full sm:w-auto"
          >
            <Download className="w-5 h-5" />
            <span>Google Play Store (Coming Soon)</span>
          </button>
          <div className="flex items-center gap-2 text-xs text-ak-text-secondary">
            <Wifi className="w-4 h-4" />
            <span>UI Prototype placeholder — store link added at MVP launch.</span>
          </div>
        </div>

        <div className="bg-ak-muted border border-ak-border rounded-card p-8 flex flex-col items-center justify-center text-center">
          <QrCode className="w-28 h-28 text-ak-primary-dark" />
          <div className="text-sm font-medium mt-3">Scan to download (placeholder QR)</div>
          <div className="text-xs text-ak-text-secondary mt-1">
            आपला कारागीर · Marathi, Hindi & English
          </div>
        </div>
      </div>
    </div>
  );
}
