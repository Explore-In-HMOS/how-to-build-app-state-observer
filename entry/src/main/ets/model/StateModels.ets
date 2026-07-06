export interface ObserverSnapshot {
  bundleName: string;
  uid: number;
  state: number;
}

export interface ProcessSnapshot {
  pid: number;
  bundleName: string;
  state: number;
}

export interface VersionInfo {
  versionName: string;
  versionCode: number;
}

export interface ProcessRow {
  pid: number;
  processName: string;
  uid: number;
  bundleNames: string;
}
