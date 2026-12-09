import { abilityAccessCtrl, bundleManager, common, Permissions, Want } from '@kit.AbilityKit';
import { geoLocationManager } from '@kit.LocationKit';
import { BusinessError } from '@kit.BasicServicesKit';
import { hilog } from '@kit.PerformanceAnalysisKit';

const DOMAIN = 0x0000;
const TAG = 'LocationService';

const LOCATION_PERMISSIONS: Permissions[] = [
  'ohos.permission.LOCATION',
  'ohos.permission.APPROXIMATELY_LOCATION'
];

const SETTINGS_BUNDLE_NAME = 'com.huawei.hmos.settings';
const SETTINGS_ABILITY_NAME = 'com.huawei.hmos.settings.MainAbility';
const LOCATION_SETTINGS_URI = 'location_settings';

export class LocationService {
  isLocationServiceEnabled(): boolean {
    try {
      return geoLocationManager.isLocationEnabled();
    } catch (error) {
      const err = error as BusinessError;
      hilog.error(DOMAIN, TAG, 'Failed to query location service status. code=%{public}d message=%{public}s',
        err.code, err.message);
      return false;
    }
  }

  async hasLocationPermission(): Promise<boolean> {
    try {
      const atManager = abilityAccessCtrl.createAtManager();
      const bundleInfo = await bundleManager.getBundleInfoForSelf(
        bundleManager.BundleFlag.GET_BUNDLE_INFO_WITH_APPLICATION
      );
      const tokenId = bundleInfo.appInfo.accessTokenId;
      for (const permission of LOCATION_PERMISSIONS) {
        const status = await atManager.checkAccessToken(tokenId, permission);
        if (status !== abilityAccessCtrl.GrantStatus.PERMISSION_GRANTED) {
          return false;
        }
      }
      return true;
    } catch (error) {
      const err = error as BusinessError;
      hilog.error(DOMAIN, TAG, 'Failed to check location permission. code=%{public}d message=%{public}s',
        err.code, err.message);
      return false;
    }
  }

  async requestLocationPermission(context: common.UIAbilityContext): Promise<boolean> {
    try {
      const atManager = abilityAccessCtrl.createAtManager();
      const result = await atManager.requestPermissionsFromUser(context, LOCATION_PERMISSIONS);
      return result.authResults.every(
        (status: number) => status === abilityAccessCtrl.GrantStatus.PERMISSION_GRANTED
      );
    } catch (error) {
      const err = error as BusinessError;
      hilog.error(DOMAIN, TAG, 'Failed to request location permission. code=%{public}d message=%{public}s',
        err.code, err.message);
      return false;
    }
  }

  async openLocationSettings(context: common.UIAbilityContext): Promise<void> {
    const want: Want = {
      bundleName: SETTINGS_BUNDLE_NAME,
      abilityName: SETTINGS_ABILITY_NAME,
      uri: LOCATION_SETTINGS_URI,
      parameters: {
        pushParams: context.abilityInfo.bundleName
      }
    };
    try {
      await context.startAbility(want);
    } catch (error) {
      const err = error as BusinessError;
      hilog.error(DOMAIN, TAG, 'Failed to open location settings. code=%{public}d message=%{public}s',
        err.code, err.message);
    }
  }
}

export default new LocationService();
