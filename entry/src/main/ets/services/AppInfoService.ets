import { appManager, bundleManager } from '@kit.AbilityKit';
import { BusinessError } from '@kit.BasicServicesKit';
import { hilog } from '@kit.PerformanceAnalysisKit';
import { ProcessRow, VersionInfo } from '../model/StateModels';

const DOMAIN: number = 0x0001;
const TAG: string = 'AppInfoService';

class AppInfoServiceImpl {
  async getVersionInfo(): Promise<VersionInfo> {
    try {
      const info: bundleManager.BundleInfo =
        await bundleManager.getBundleInfoForSelf(bundleManager.BundleFlag.GET_BUNDLE_INFO_WITH_APPLICATION);
      return { versionName: info.versionName, versionCode: info.versionCode } as VersionInfo;
    } catch (err) {
      const e = err as BusinessError;
      hilog.error(DOMAIN, TAG, 'getVersionInfo failed: code %{public}d, %{public}s', e.code, e.message);
      return { versionName: `error (code ${e.code})`, versionCode: 0 } as VersionInfo;
    }
  }

  async getProcesses(): Promise<ProcessRow[]> {
    try {
      const list: Array<appManager.ProcessInformation> =
        await appManager.getRunningProcessInformation();
      return list.map((p): ProcessRow => {
        return {
          pid: p.pid,
          processName: p.processName,
          uid: p.uid,
          bundleNames: p.bundleNames.join(', ')
        } as ProcessRow;
      });
    } catch (err) {
      const e = err as BusinessError;
      hilog.error(DOMAIN, TAG, 'getProcesses failed: code %{public}d, %{public}s', e.code, e.message);
      return [];
    }
  }
}

const appInfoService: AppInfoServiceImpl = new AppInfoServiceImpl();
export default appInfoService;
