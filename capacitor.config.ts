import type { CapacitorConfig } from '@capacitor/cli';
const config: CapacitorConfig = {
  appId: 'com.abisakhir.almanasa',
  appName: 'منصة ابي صخير',
  webDir: 'www',
  server: {
    url: 'https://al-manasa-ios.vercel.app',
    cleartext: true
  }
};
export default config;
